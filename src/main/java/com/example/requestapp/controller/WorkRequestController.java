package com.example.requestapp.controller;

import com.example.requestapp.domain.User;
import com.example.requestapp.domain.WorkRequestStatus;
import com.example.requestapp.dto.workcomment.WorkCommentCreateDto;
import com.example.requestapp.dto.workrequest.WorkRequestCreateDto;
import com.example.requestapp.dto.workrequest.WorkRequestSearchDto;
import com.example.requestapp.dto.workrequest.WorkRequestUpdateDto;
import com.example.requestapp.service.AuthService;
import com.example.requestapp.service.WorkCommentService;
import com.example.requestapp.service.WorkRequestService;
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
@RequestMapping("/work-requests")
public class WorkRequestController {

    private final WorkRequestService workRequestService;
    private final WorkCommentService workCommentService;
    private final AuthService authService;

    public WorkRequestController(WorkRequestService workRequestService,
                                 WorkCommentService workCommentService,
                                 AuthService authService) {
        this.workRequestService = workRequestService;
        this.workCommentService = workCommentService;
        this.authService = authService;
    }

    @ModelAttribute("statuses")
    public WorkRequestStatus[] statuses() {
        return WorkRequestStatus.values();
    }

    @GetMapping
    public String list(@ModelAttribute("search") WorkRequestSearchDto searchDto,
                       @RequestParam(defaultValue = "0") int page,
                       Model model) {
        Page<?> workRequests = workRequestService.getWorkRequests(searchDto, page);
        model.addAttribute("workRequests", workRequests);
        return "workrequest/list";
    }

    @GetMapping("/new")
    public String createForm(Model model) {
        model.addAttribute("workRequestForm", new WorkRequestCreateDto());
        model.addAttribute("formAction", "/work-requests");
        model.addAttribute("formTitle", "업무 요청 등록");
        return "workrequest/form";
    }

    @PostMapping
    public String create(@Valid @ModelAttribute("workRequestForm") WorkRequestCreateDto dto,
                         BindingResult bindingResult,
                         @AuthenticationPrincipal UserDetails userDetails,
                         Model model,
                         RedirectAttributes redirectAttributes) {
        if (bindingResult.hasErrors()) {
            model.addAttribute("formAction", "/work-requests");
            model.addAttribute("formTitle", "업무 요청 등록");
            return "workrequest/form";
        }

        User user = authService.getUser(userDetails.getUsername());
        Long id = workRequestService.create(dto, user);
        redirectAttributes.addFlashAttribute("message", "업무 요청이 등록되었습니다.");
        return "redirect:/work-requests/" + id;
    }

    @GetMapping("/{id}")
    public String detail(@PathVariable Long id, Model model) {
        model.addAttribute("workRequest", workRequestService.getWorkRequest(id));
        model.addAttribute("comments", workCommentService.getComments(id));
        model.addAttribute("commentForm", new WorkCommentCreateDto());
        return "workrequest/detail";
    }

    @GetMapping("/{id}/edit")
    public String editForm(@PathVariable Long id, Model model) {
        model.addAttribute("workRequestForm", workRequestService.getWorkRequestUpdateDto(id));
        model.addAttribute("formAction", "/work-requests/" + id + "/edit");
        model.addAttribute("formTitle", "업무 요청 수정");
        return "workrequest/form";
    }

    @PostMapping("/{id}/edit")
    public String edit(@PathVariable Long id,
                       @Valid @ModelAttribute("workRequestForm") WorkRequestUpdateDto dto,
                       BindingResult bindingResult,
                       Model model,
                       RedirectAttributes redirectAttributes) {
        if (bindingResult.hasErrors()) {
            model.addAttribute("formAction", "/work-requests/" + id + "/edit");
            model.addAttribute("formTitle", "업무 요청 수정");
            return "workrequest/form";
        }

        workRequestService.update(id, dto);
        redirectAttributes.addFlashAttribute("message", "업무 요청이 수정되었습니다.");
        return "redirect:/work-requests/" + id;
    }

    @PostMapping("/{id}/delete")
    public String delete(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        workRequestService.delete(id);
        redirectAttributes.addFlashAttribute("message", "업무 요청이 삭제되었습니다.");
        return "redirect:/work-requests";
    }

    @PostMapping("/{id}/status")
    public String changeStatus(@PathVariable Long id,
                               @RequestParam WorkRequestStatus status,
                               RedirectAttributes redirectAttributes) {
        workRequestService.changeStatus(id, status);
        redirectAttributes.addFlashAttribute("message", "업무 요청 상태가 변경되었습니다.");
        return "redirect:/work-requests/" + id;
    }

    @PostMapping("/{id}/comments")
    public String createComment(@PathVariable Long id,
                                @Valid @ModelAttribute("commentForm") WorkCommentCreateDto dto,
                                BindingResult bindingResult,
                                @AuthenticationPrincipal UserDetails userDetails,
                                Model model,
                                RedirectAttributes redirectAttributes) {
        if (bindingResult.hasErrors()) {
            model.addAttribute("workRequest", workRequestService.getWorkRequest(id));
            model.addAttribute("comments", workCommentService.getComments(id));
            return "workrequest/detail";
        }

        User user = authService.getUser(userDetails.getUsername());
        workCommentService.create(workRequestService.getEntity(id), dto, user);
        redirectAttributes.addFlashAttribute("message", "댓글이 등록되었습니다.");
        return "redirect:/work-requests/" + id;
    }
}
