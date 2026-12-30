package com.duxuan.backend.destination;

import com.duxuan.backend.common.BusinessException;
import com.duxuan.backend.common.ErrorCode;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Locale;
import java.util.Set;
import java.util.UUID;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

@Service
public class LocalImageStorage {

	private static final Set<String> ALLOWED_TYPES = Set.of("image/jpeg", "image/png", "image/webp");
	private static final long MAX_BYTES = 5 * 1024 * 1024;

	private final Path uploadRoot;

	public LocalImageStorage(@Value("${app.upload.dir:uploads}") String uploadDir) throws IOException {
		this.uploadRoot = Path.of(uploadDir).toAbsolutePath().normalize();
		Files.createDirectories(this.uploadRoot.resolve("destinations"));
		Files.createDirectories(this.uploadRoot.resolve("festivals"));
		Files.createDirectories(this.uploadRoot.resolve("avatars"));
	}

	public String storeDestinationImage(MultipartFile file) {
		return storeImage(file, "destinations");
	}

	public String storeFestivalImage(MultipartFile file) {
		return storeImage(file, "festivals");
	}

	public String storeAvatarImage(MultipartFile file) {
		return storeImage(file, "avatars");
	}

	private String storeImage(MultipartFile file, String folder) {
		if (file == null || file.isEmpty()) {
			throw new BusinessException(ErrorCode.BAD_REQUEST, "File ảnh không được để trống", HttpStatus.BAD_REQUEST);
		}
		if (file.getSize() > MAX_BYTES) {
			throw new BusinessException(ErrorCode.BAD_REQUEST, "Ảnh tối đa 5MB", HttpStatus.BAD_REQUEST);
		}
		String contentType = file.getContentType() == null ? "" : file.getContentType().toLowerCase(Locale.ROOT);
		if (!ALLOWED_TYPES.contains(contentType)) {
			throw new BusinessException(ErrorCode.BAD_REQUEST, "Chỉ nhận ảnh JPEG, PNG hoặc WEBP", HttpStatus.BAD_REQUEST);
		}

		String extension = switch (contentType) {
			case "image/png" -> ".png";
			case "image/webp" -> ".webp";
			default -> ".jpg";
		};
		String filename = UUID.randomUUID() + extension;
		Path destination = uploadRoot.resolve(folder).resolve(filename).normalize();
		if (!destination.startsWith(uploadRoot)) {
			throw new BusinessException(ErrorCode.BAD_REQUEST, "Đường dẫn ảnh không hợp lệ", HttpStatus.BAD_REQUEST);
		}
		try {
			file.transferTo(destination);
		} catch (IOException ex) {
			throw new BusinessException(ErrorCode.INTERNAL_ERROR, "Không lưu được ảnh", HttpStatus.INTERNAL_SERVER_ERROR);
		}
		return "/uploads/" + folder + "/" + filename;
	}

	public void deleteIfLocal(String imageUrl) {
		if (imageUrl == null
				|| !(imageUrl.startsWith("/uploads/destinations/")
						|| imageUrl.startsWith("/uploads/festivals/")
						|| imageUrl.startsWith("/uploads/avatars/"))) {
			return;
		}
		Path file = uploadRoot.resolve(imageUrl.substring("/uploads/".length())).normalize();
		if (!file.startsWith(uploadRoot)) {
			return;
		}
		try {
			Files.deleteIfExists(file);
		} catch (IOException ignored) {
			// Giữ bản ghi DB đã xóa; file sót sẽ được dọn thủ công nếu cần.
		}
	}
}
