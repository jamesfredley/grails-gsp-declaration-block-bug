package com.example

class BugDemoController {

    def index() {
        // This action renders a GSP that uses <%! %> declaration blocks.
        // In Grails 7.0.7 (and all prior versions), this causes a 500 error
        // at runtime because the GSP parser generates broken Groovy code.
    }

    def safe() {
        // This action renders a GSP that uses <% %> scriptlet blocks instead.
        // This works correctly and demonstrates the proper alternative.
    }
}
