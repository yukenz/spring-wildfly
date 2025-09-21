package id.co.awan.springwildfly.controller

import org.springframework.web.bind.annotation.GetMapping
import org.springframework.web.bind.annotation.RestController


@RestController
class HelloApi {

    @GetMapping("/hello")
    fun hello(): String = "Hello from Spring Boot"

}