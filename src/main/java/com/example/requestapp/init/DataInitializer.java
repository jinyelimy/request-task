package com.example.requestapp.init;

import com.example.requestapp.domain.Notice;
import com.example.requestapp.domain.Role;
import com.example.requestapp.domain.User;
import com.example.requestapp.domain.WorkComment;
import com.example.requestapp.domain.WorkRequest;
import com.example.requestapp.domain.WorkRequestStatus;
import com.example.requestapp.repository.NoticeRepository;
import com.example.requestapp.repository.UserRepository;
import com.example.requestapp.repository.WorkCommentRepository;
import com.example.requestapp.repository.WorkRequestRepository;
import jakarta.annotation.PostConstruct;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

@Component
public class DataInitializer {

    private final UserRepository userRepository;
    private final NoticeRepository noticeRepository;
    private final WorkRequestRepository workRequestRepository;
    private final WorkCommentRepository workCommentRepository;
    private final PasswordEncoder passwordEncoder;

    public DataInitializer(UserRepository userRepository,
                           NoticeRepository noticeRepository,
                           WorkRequestRepository workRequestRepository,
                           WorkCommentRepository workCommentRepository,
                           PasswordEncoder passwordEncoder) {
        this.userRepository = userRepository;
        this.noticeRepository = noticeRepository;
        this.workRequestRepository = workRequestRepository;
        this.workCommentRepository = workCommentRepository;
        this.passwordEncoder = passwordEncoder;
    }

    @PostConstruct
    @Transactional
    public void init() {
        if (userRepository.count() > 0) {
            return;
        }

        User admin = userRepository.save(new User("admin", passwordEncoder.encode("admin1234"), "관리자", Role.ADMIN));
        User user = userRepository.save(new User("user1", passwordEncoder.encode("user1234"), "일반사용자", Role.USER));

        noticeRepository.save(new Notice("시스템 점검 안내", "이번 주 금요일 18시에 시스템 점검이 예정되어 있습니다.", admin));
        noticeRepository.save(new Notice("업무 요청 정책 공지", "업무 요청 등록 시 상세 설명을 충분히 작성해 주세요.", admin));

        WorkRequest request1 = new WorkRequest("노트북 교체 요청", "개발용 노트북 성능 저하로 교체가 필요합니다.", user);
        request1.changeStatus(WorkRequestStatus.IN_PROGRESS);
        workRequestRepository.save(request1);

        WorkRequest request2 = new WorkRequest("VPN 계정 발급", "신규 입사자용 VPN 계정 생성 요청입니다.", user);
        request2.changeStatus(WorkRequestStatus.REQUESTED);
        workRequestRepository.save(request2);

        workCommentRepository.save(new WorkComment("IT팀에서 확인 중입니다.", request1, admin));
        workCommentRepository.save(new WorkComment("장비 재고 확인 후 안내드리겠습니다.", request1, admin));
        workCommentRepository.save(new WorkComment("보안 승인 후 처리 예정입니다.", request2, admin));
    }
}
