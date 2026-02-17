package com.example

class UrlMappings {
    static mappings = {
        "/bugDemo/$action?"(controller: "bugDemo")

        "/$controller/$action?/$id?(.$format)?"{
            constraints {
                // apply constraints here
            }
        }

        "/"(view:"/index")
        "500"(view:'/error')
        "404"(view:'/notFound')

    }
}
