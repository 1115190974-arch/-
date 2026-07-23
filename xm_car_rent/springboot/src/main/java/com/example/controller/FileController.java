package com.example.controller;

import cn.hutool.core.collection.CollUtil;
import cn.hutool.core.io.FileUtil;
import cn.hutool.core.lang.Dict;
import cn.hutool.core.util.StrUtil;
import cn.hutool.crypto.digest.DigestUtil;
import com.example.common.Result;
import jakarta.servlet.http.HttpServletResponse;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.OutputStream;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/files")
public class FileController {

    private static final Logger log = LoggerFactory.getLogger(FileController.class);

    @Value("${file.upload-dir:${user.dir}/files/}")
    private String filePath;

    @Value("${fileBaseUrl:}")
    private String fileBaseUrl;

    /**
     * 文件上传
     * @param file 上传的文件
     * @param oldUrl 旧文件URL（可选），传入后会自动删除旧文件，避免重复文件堆积
     */
    @PostMapping("/upload")
    public Result upload(MultipartFile file, @RequestParam(value = "oldUrl", required = false) String oldUrl) {
        String originalName = file.getOriginalFilename();
        String fileName = originalName;
        try {
            if (!FileUtil.isDirectory(filePath)) {
                FileUtil.mkdir(filePath);
            }
            byte[] bytes = file.getBytes();
            String md5 = DigestUtil.md5Hex(bytes);

            // 如果旧文件内容和新文件相同，直接复用旧文件，不产生新文件
            String oldFileName = extractFileName(oldUrl);
            if (StrUtil.isNotEmpty(oldFileName)) {
                File oldFile = new File(filePath + oldFileName);
                if (oldFile.exists() && DigestUtil.md5Hex(oldFile).equals(md5)) {
                    String url = fileBaseUrl + "/files/download/" + oldFileName;
                    return Result.success(url);
                }
            }

            // 在 files 目录中查找是否已有相同内容的文件
            File existingFile = findExistingFileByMd5(md5);
            if (existingFile != null) {
                // 删除旧文件（如果不是同一个文件）
                deleteOldFile(oldUrl, existingFile.getName());
                String url = fileBaseUrl + "/files/download/" + existingFile.getName();
                return Result.success(url);
            }

            // 没有重复内容，保存新文件
            fileName = System.currentTimeMillis() + "-" + originalName;
            String realFilePath = filePath + fileName;
            FileUtil.writeBytes(bytes, realFilePath);
            deleteOldFile(oldUrl, null);
        } catch (Exception e) {
            log.error(fileName + "--文件上传失败", e);
        }
        String url = fileBaseUrl + "/files/download/" + fileName;
        return Result.success(url);
    }

    /**
     * 从文件URL中提取文件名
     */
    private String extractFileName(String url) {
        if (StrUtil.isEmpty(url) || !url.contains("/files/download/")) {
            return null;
        }
        return url.substring(url.lastIndexOf("/files/download/") + "/files/download/".length());
    }

    /**
     * 根据MD5查找files目录中已存在的相同内容文件
     */
    private File findExistingFileByMd5(String md5) {
        File dir = new File(filePath);
        File[] files = dir.listFiles();
        if (files == null) {
            return null;
        }
        for (File f : files) {
            if (f.isFile() && DigestUtil.md5Hex(f).equals(md5)) {
                return f;
            }
        }
        return null;
    }

    /**
     * 删除旧文件（可指定需要保留的文件名）
     */
    private void deleteOldFile(String oldUrl, String keepFileName) {
        String oldFileName = extractFileName(oldUrl);
        if (StrUtil.isEmpty(oldFileName) || oldFileName.equals(keepFileName)) {
            return;
        }
        String oldFilePath = filePath + oldFileName;
        if (FileUtil.exist(oldFilePath)) {
            FileUtil.del(oldFilePath);
            log.info("已删除旧文件：" + oldFileName);
        }
    }

    /**
     * 获取文件
     */
    @GetMapping("/download/{fileName}")
    public void download(@PathVariable String fileName, HttpServletResponse response) {
        OutputStream os;
        try {
            if (StrUtil.isNotEmpty(fileName)) {
                String lowerFileName = fileName.toLowerCase();
                String contentType = "application/octet-stream";
                
                if (lowerFileName.endsWith(".jpg") || lowerFileName.endsWith(".jpeg")) {
                    contentType = "image/jpeg";
                } else if (lowerFileName.endsWith(".png")) {
                    contentType = "image/png";
                } else if (lowerFileName.endsWith(".gif")) {
                    contentType = "image/gif";
                } else if (lowerFileName.endsWith(".webp")) {
                    contentType = "image/webp";
                } else if (lowerFileName.endsWith(".jfif")) {
                    contentType = "image/jpeg";
                } else if (lowerFileName.endsWith(".mp4")) {
                    contentType = "video/mp4";
                } else if (lowerFileName.endsWith(".webm")) {
                    contentType = "video/webm";
                } else if (lowerFileName.endsWith(".ogg")) {
                    contentType = "video/ogg";
                }
                
                response.addHeader("Content-Disposition", "inline;filename=" + URLEncoder.encode(fileName, StandardCharsets.UTF_8));
                response.setContentType(contentType);
                byte[] bytes = FileUtil.readBytes(filePath + fileName);
                os = response.getOutputStream();
                os.write(bytes);
                os.flush();
                os.close();
            }
        } catch (Exception e) {
            log.warn("文件下载失败：" + fileName, e);
        }
    }

    /**
     * wang-editor编辑器文件上传接口
     */
    @PostMapping("/wang/upload")
    public Map<String, Object> wangEditorUpload(MultipartFile file) {
        String originalName = file.getOriginalFilename();
        String fileName = originalName;
        try {
            if (!FileUtil.isDirectory(filePath)) {
                FileUtil.mkdir(filePath);
            }
            byte[] bytes = file.getBytes();
            String md5 = DigestUtil.md5Hex(bytes);

            // 查找是否已有相同内容的文件
            File existingFile = findExistingFileByMd5(md5);
            if (existingFile != null) {
                fileName = existingFile.getName();
            } else {
                fileName = System.currentTimeMillis() + "-" + originalName;
                FileUtil.writeBytes(bytes, filePath + fileName);
            }
            System.out.println(originalName + "--上传成功");
        } catch (Exception e) {
            System.err.println(originalName + "--文件上传失败");
        }
        String http = fileBaseUrl + "/files/download/";
        Map<String, Object> resMap = new HashMap<>();
        // wangEditor上传图片成功后， 需要返回的参数
        resMap.put("errno", 0);
        resMap.put("data", CollUtil.newArrayList(Dict.create().set("url", http + fileName)));
        return resMap;
    }

}
