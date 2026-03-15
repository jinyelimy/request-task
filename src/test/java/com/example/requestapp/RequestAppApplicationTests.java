package com.example.requestapp;

import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestBuilders.formLogin;
import static org.springframework.security.test.web.servlet.response.SecurityMockMvcResultMatchers.authenticated;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.redirectedUrl;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.web.servlet.MockMvc;

@SpringBootTest
@AutoConfigureMockMvc
class RequestAppApplicationTests {

    @Autowired
    private MockMvc mockMvc;

    @Test
    void loginPageLoads() throws Exception {
        mockMvc.perform(get("/login"))
                .andExpect(status().isOk());
    }

    @Test
    void userCanLoginAndSeeWorkRequests() throws Exception {
        mockMvc.perform(formLogin("/login").user("user1").password("user1234"))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/"))
                .andExpect(authenticated().withUsername("user1"));
    }

    @Test
    void adminCanCreateNotice() throws Exception {
        mockMvc.perform(post("/notices")
                        .with(org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.user("admin").roles("ADMIN"))
                        .param("title", "테스트 공지")
                        .param("content", "공지 내용"))
                .andExpect(status().is3xxRedirection());
    }

    @Test
    void userCanCreateWorkRequestChangeStatusAndComment() throws Exception {
        mockMvc.perform(post("/work-requests")
                        .with(org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.user("user1").roles("USER"))
                        .param("title", "테스트 업무")
                        .param("description", "업무 요청 내용"))
                .andExpect(status().is3xxRedirection());

        mockMvc.perform(post("/work-requests/1/status")
                        .with(org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.user("user1").roles("USER"))
                        .param("status", "COMPLETED"))
                .andExpect(status().is3xxRedirection());

        mockMvc.perform(post("/work-requests/1/comments")
                        .with(org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.user("user1").roles("USER"))
                        .param("content", "테스트 댓글"))
                .andExpect(status().is3xxRedirection());
    }
}
