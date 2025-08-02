package com.springfirst.springBootWeb1.model;

import org.springframework.context.annotation.Bean;         
import org.springframework.context.annotation.Configuration;
import org.springframework.security.access.SecurityConfig;
import org.springframework.security.config.Customizer;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configurers.AuthorizeHttpRequestsConfigurer;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;


import org.springframework.security.provisioning.InMemoryUserDetailsManager;
import org.springframework.security.web.SecurityFilterChain;

import static org.springframework.security.config.Customizer.withDefaults;
import static org.springframework.security.core.userdetails.User.*;


@Configuration
@EnableWebSecurity
public class AppSecurityConfiguration{



    @Bean
    public UserDetailsService userdetailsservice(){
        UserDetails user = User
                .withUsername("abc")
                .password("{noop}1111")
                .roles("User")
                .build();

                return new InMemoryUserDetailsManager(user);
    }

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception{
        http
                .csrf(csrf->csrf.ignoringRequestMatchers("/applied"))
                .authorizeHttpRequests(
                        authz ->authz
                        .requestMatchers("/admin/**").authenticated()
                                .requestMatchers("/applied").permitAll()
                        .anyRequest().permitAll()
                )
                .formLogin(form->form.permitAll())
                .httpBasic(withDefaults());


        return http.build();


    }
}
