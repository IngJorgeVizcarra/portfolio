package com.portfolio.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.web.SecurityFilterChain;

@Configuration
@EnableWebSecurity
public class SecurityConfig {

    @Bean
    public SecurityFilterChain securityFilterChain(HttpSecurity http) throws Exception {
        http
            .csrf(csrf -> csrf.disable())
            .cors(cors -> cors.configure(http))
            .authorizeHttpRequests(auth -> auth
                // Endpoints públicos del portafolio
                .requestMatchers(
                    "/about",
                    "/skills",
                    "/experience",
                    "/certifications",
                    "/projects",
                    "/contact",
                    "/actuator/health"
                ).permitAll()
                // Todo lo demás requiere autenticación (panel admin futuro)
                .anyRequest().authenticated()
            );

        return http.build();
    }
}
