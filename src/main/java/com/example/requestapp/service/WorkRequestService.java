package com.example.requestapp.service;

import com.example.requestapp.domain.User;
import com.example.requestapp.domain.WorkRequest;
import com.example.requestapp.domain.WorkRequestStatus;
import com.example.requestapp.dto.workrequest.WorkRequestCreateDto;
import com.example.requestapp.dto.workrequest.WorkRequestResponseDto;
import com.example.requestapp.dto.workrequest.WorkRequestSearchDto;
import com.example.requestapp.dto.workrequest.WorkRequestUpdateDto;
import com.example.requestapp.exception.NotFoundException;
import com.example.requestapp.repository.WorkRequestRepository;
import java.time.format.DateTimeFormatter;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional(readOnly = true)
public class WorkRequestService {

    private static final DateTimeFormatter DATE_TIME_FORMATTER = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm");

    private final WorkRequestRepository workRequestRepository;

    public WorkRequestService(WorkRequestRepository workRequestRepository) {
        this.workRequestRepository = workRequestRepository;
    }

    public Page<WorkRequestResponseDto> getWorkRequests(WorkRequestSearchDto searchDto, int page) {
        Pageable pageable = PageRequest.of(page, 10, Sort.by(Sort.Direction.DESC, "createdAt"));
        String keyword = searchDto.getKeyword() == null ? "" : searchDto.getKeyword();
        Page<WorkRequest> requests;

        if (searchDto.getStatus() != null && !searchDto.getStatus().isBlank()) {
            WorkRequestStatus status = WorkRequestStatus.valueOf(searchDto.getStatus());
            requests = workRequestRepository.findByTitleContainingIgnoreCaseAndStatus(keyword, status, pageable);
        } else {
            requests = workRequestRepository.findByTitleContainingIgnoreCase(keyword, pageable);
        }

        return requests.map(this::toDto);
    }

    public WorkRequestResponseDto getWorkRequest(Long id) {
        return toDto(findWorkRequest(id));
    }

    public WorkRequest getEntity(Long id) {
        return findWorkRequest(id);
    }

    @Transactional
    public Long create(WorkRequestCreateDto dto, User requester) {
        WorkRequest workRequest = new WorkRequest(dto.getTitle(), dto.getDescription(), requester);
        return workRequestRepository.save(workRequest).getId();
    }

    public WorkRequestUpdateDto getWorkRequestUpdateDto(Long id) {
        WorkRequest workRequest = findWorkRequest(id);
        WorkRequestUpdateDto dto = new WorkRequestUpdateDto();
        dto.setTitle(workRequest.getTitle());
        dto.setDescription(workRequest.getDescription());
        return dto;
    }

    @Transactional
    public void update(Long id, WorkRequestUpdateDto dto) {
        WorkRequest workRequest = findWorkRequest(id);
        workRequest.update(dto.getTitle(), dto.getDescription());
    }

    @Transactional
    public void delete(Long id) {
        workRequestRepository.delete(findWorkRequest(id));
    }

    @Transactional
    public void changeStatus(Long id, WorkRequestStatus status) {
        WorkRequest workRequest = findWorkRequest(id);
        workRequest.changeStatus(status);
    }

    private WorkRequest findWorkRequest(Long id) {
        return workRequestRepository.findById(id)
                .orElseThrow(() -> new NotFoundException("업무 요청을 찾을 수 없습니다."));
    }

    private WorkRequestResponseDto toDto(WorkRequest workRequest) {
        return new WorkRequestResponseDto(
                workRequest.getId(),
                workRequest.getTitle(),
                workRequest.getDescription(),
                workRequest.getStatus(),
                workRequest.getRequester().getName(),
                workRequest.getCreatedAt().format(DATE_TIME_FORMATTER),
                workRequest.getUpdatedAt().format(DATE_TIME_FORMATTER)
        );
    }
}
