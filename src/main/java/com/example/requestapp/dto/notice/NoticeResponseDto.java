package com.example.requestapp.dto.notice;

public class NoticeResponseDto {

    private final Long id;
    private final String title;
    private final String content;
    private final String authorName;
    private final String createdAt;
    private final String updatedAt;

    public NoticeResponseDto(Long id, String title, String content, String authorName, String createdAt, String updatedAt) {
        this.id = id;
        this.title = title;
        this.content = content;
        this.authorName = authorName;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
    }

    public Long getId() {
        return id;
    }

    public String getTitle() {
        return title;
    }

    public String getContent() {
        return content;
    }

    public String getAuthorName() {
        return authorName;
    }

    public String getCreatedAt() {
        return createdAt;
    }

    public String getUpdatedAt() {
        return updatedAt;
    }
}
