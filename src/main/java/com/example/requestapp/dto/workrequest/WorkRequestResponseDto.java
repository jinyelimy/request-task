package com.example.requestapp.dto.workrequest;

import com.example.requestapp.domain.WorkRequestStatus;

public class WorkRequestResponseDto {

    private final Long id;
    private final String title;
    private final String description;
    private final WorkRequestStatus status;
    private final String requesterName;
    private final String createdAt;
    private final String updatedAt;

    public WorkRequestResponseDto(Long id, String title, String description, WorkRequestStatus status,
                                  String requesterName, String createdAt, String updatedAt) {
        this.id = id;
        this.title = title;
        this.description = description;
        this.status = status;
        this.requesterName = requesterName;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
    }

    public Long getId() {
        return id;
    }

    public String getTitle() {
        return title;
    }

    public String getDescription() {
        return description;
    }

    public WorkRequestStatus getStatus() {
        return status;
    }

    public String getRequesterName() {
        return requesterName;
    }

    public String getCreatedAt() {
        return createdAt;
    }

    public String getUpdatedAt() {
        return updatedAt;
    }
}
