package com.example.requestapp.controller;

import com.example.requestapp.domain.User;
import com.example.requestapp.dto.notice.NoticeCreateDto;
import com.example.requestapp.dto.notice.NoticeUpdateDto;
import com.example.requestapp.service.AuthService;
import com.example.requestapp.service.NoticeService;
import jakarta.validation.Valid;
import org.springframework.data.domain.Page;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/notices")
public class NoticeController {

    private final NoticeService noticeService;
    private final AuthService authService;

    public NoticeController(NoticeService noticeService, AuthService authService) {
        this.noticeService = noticeService;
        this.authService = authService;
    }

    @GetMapping
    public String list(@RequestParam(defaultValue = "") String keyword,
                       @RequestParam(defaultValue = "0") int page,
                       Model model) {
        Page<?> notices = noticeService.getNotices(keyword, page);
        model.addAttribute("notices", notices);
        model.addAttribute("keyword", keyword);
        return "notice/list";
    }

    @GetMapping("/new")
    public String createForm(Model model) {
        model.addAttribute("noticeForm", new NoticeCreateDto());
        model.addAttribute("formAction", "/notices");
        model.addAttribute("formTitle", "공지사항 등록");
        return "notice/form";
    }

    @PostMapping
    public String create(@Valid @ModelAttribute("noticeForm") NoticeCreateDto dto,
                         BindingResult bindingResult,
                         @AuthenticationPrincipal UserDetails userDetails,
                         Model model,
                         RedirectAttributes redirectAttributes) {
        if (bindingResult.hasErrors()) {
            model.addAttribute("formAction", "/notices");
            model.addAttribute("formTitle", "공지사항 등록");
            return "notice/form";
        }

        User user = authService.getUser(userDetails.getUsername());
        Long id = noticeService.create(dto, user);
        redirectAttributes.addFlashAttribute("message", "공지사항이 등록되었습니다.");
        return "redirect:/notices/" + id;
    }

    @GetMapping("/{id}")
    public String detail(@PathVariable Long id, Model model) {
        model.addAttribute("notice", noticeService.getNotice(id));
        return "notice/detail";
    }

    @GetMapping("/{id}/edit")
    public String editForm(@PathVariable Long id, Model model) {
        model.addAttribute("noticeForm", noticeService.getNoticeUpdateDto(id));
        model.addAttribute("formAction", "/notices/" + id + "/edit");
        model.addAttribute("formTitle", "공지사항 수정");
        model.addAttribute("noticeId", id);
        return "notice/form";
    }

    @PostMapping("/{id}/edit")
    public String edit(@PathVariable Long id,
                       @Valid @ModelAttribute("noticeForm") NoticeUpdateDto dto,
                       BindingResult bindingResult,
                       Model model,
                       RedirectAttributes redirectAttributes) {
        if (bindingResult.hasErrors()) {
            model.addAttribute("formAction", "/notices/" + id + "/edit");
            model.addAttribute("formTitle", "공지사항 수정");
            model.addAttribute("noticeId", id);
            return "notice/form";
        }

        noticeService.update(id, dto);
        redirectAttributes.addFlashAttribute("message", "공지사항이 수정되었습니다.");
        return "redirect:/notices/" + id;
    }

    @PostMapping("/{id}/delete")
    public String delete(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        noticeService.delete(id);
        redirectAttributes.addFlashAttribute("message", "공지사항이 삭제되었습니다.");
        return "redirect:/notices";
    }
}
