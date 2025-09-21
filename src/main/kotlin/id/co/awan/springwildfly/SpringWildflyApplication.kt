package id.co.awan.springwildfly

import org.springframework.boot.autoconfigure.SpringBootApplication
import org.springframework.boot.builder.SpringApplicationBuilder
import org.springframework.boot.runApplication
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer

@SpringBootApplication
class SpringWildflyApplication : SpringBootServletInitializer() {
    override fun configure(application: SpringApplicationBuilder): SpringApplicationBuilder {
        return application.sources(SpringWildflyApplication::class.java)
    }
}

fun main(args: Array<String>) {
    runApplication<SpringWildflyApplication>(*args)
}
