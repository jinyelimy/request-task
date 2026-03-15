package com.example.requestapp.service;

import com.example.requestapp.domain.Notice;
import com.example.requestapp.domain.User;
import com.example.requestapp.dto.notice.NoticeCreateDto;
import com.example.requestapp.dto.notice.NoticeResponseDto;
import com.example.requestapp.dto.notice.NoticeUpdateDto;
import com.example.requestapp.exception.NotFoundException;
import com.example.requestapp.repository.NoticeRepository;
import java.time.format.DateTimeFormatter;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional(readOnly = true)
public class NoticeService {

    private static final DateTimeFormatter DATE_TIME_FORMATTER = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm");

    private final NoticeRepository noticeRepository;

    public NoticeService(NoticeRepository noticeRepository) {
        this.noticeRepository = noticeRepository;
    }

    public Page<NoticeResponseDto> getNotices(String keyword, int page) {
        Pageable pageable = PageRequest.of(page, 10, Sort.by(Sort.Direction.DESC, "createdAt"));
        Page<Notice> notices = (keyword == null || keyword.isBlank())
                ? noticeRepository.findAll(pageable)
                : noticeRepository.findByTitleContainingIgnoreCase(keyword, pageable);
        return notices.map(this::toDto);
    }

    public NoticeResponseDto getNotice(Long id) {
        return toDto(findNotice(id));
    }

    @Transactional
    public Long create(NoticeCreateDto dto, User author) {
        Notice notice = new Notice(dto.getTitle(), dto.getContent(), author);
        return noticeRepository.save(notice).getId();
    }

    @Transactional
    public void update(Long id, NoticeUpdateDto dto) {
        Notice notice = findNotice(id);
        notice.update(dto.getTitle(), dto.getContent());
    }

    @Transactional
    public void delete(Long id) {
        noticeRepository.delete(findNotice(id));
    }

    public NoticeUpdateDto getNoticeUpdateDto(Long id) {
        Notice notice = findNotice(id);
        NoticeUpdateDto dto = new NoticeUpdateDto();
        dto.setTitle(notice.getTitle());
        dto.setContent(notice.getContent());
        return dto;
    }

    private Notice findNotice(Long id) {
        return noticeRepository.findById(id)
                .orElseThrow(() -> new NotFoundException("공지사항을 찾을 수 없습니다."));
    }

    private NoticeResponseDto toDto(Notice notice) {
        return new NoticeResponseDto(
                notice.getId(),
                notice.getTitle(),
                notice.getContent(),
                notice.getAuthor().getName(),
                notice.getCreatedAt().format(DATE_TIME_FORMATTER),
                notice.getUpdatedAt().format(DATE_TIME_FORMATTER)
        );
    }
}
