package com.duxuan.backend.destination;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Entity
@Table(name = "destination_images")
public class DestinationImage {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Long id;

	@ManyToOne(fetch = FetchType.LAZY, optional = false)
	@JoinColumn(name = "destination_id", nullable = false)
	private Destination destination;

	@Column(name = "image_url", nullable = false, length = 500)
	private String imageUrl;

	@Column(length = 255)
	private String caption;

	@Column(name = "is_thumbnail", nullable = false)
	private boolean thumbnail;

	@Column(name = "display_order", nullable = false)
	private int displayOrder;
}
