# GSP Declaration Block (<%! %>) Causes 500 Error — Sample Application

Demonstrates that JSP-style declaration blocks (`<%! ... %>`) in Groovy Server Pages cause a 500 error at runtime with no useful diagnostic message.

## Bug Description

When a GSP contains a JSP-style declaration block:

```gsp
<%! int counter = 0; %>
```

The application compiles and starts normally, but rendering the page at runtime produces a 500 Internal Server Error. The error message gives no indication that the declaration block syntax is the cause.

## Root Cause

The GSP parser (`GroovyPageParser.java`) uses a two-pass system:
- **Pass 1** (pre-scan): The `declare()` method runs here and writes content to the output stream
- **Pass 2** (code generation): The `declare()` method is skipped via `if (finalPass) return;`

This causes the declaration content to be written between the `package` statement and the `class` definition in the generated Groovy code, creating a broken script+class hybrid that fails at runtime.

The `declare()` method has had this broken implementation since Grails 1.1 (March 2009). Declaration blocks have **never** worked correctly in any version of Grails.

## How to Reproduce

### 1. Start the application

```bash
./gradlew bootRun
```

### 2. Visit the working page (scriptlet)

```
http://localhost:8080/bugDemo/safe
```

This page uses `<% int counter = 0; %>` (standard scriptlet) and renders correctly.

### 3. Visit the broken page (declaration block)

```
http://localhost:8080/bugDemo/index
```

This page uses `<%! int counter = 0; %>` (declaration block) and produces a 500 error.

## Expected Behavior

The GSP parser should reject `<%! ... %>` syntax at parse/compile time with a clear error message explaining that declaration blocks are not supported in GSP, and suggesting `<% ... %>` as an alternative.

## Actual Behavior

The application compiles and starts without any warnings. At runtime, when the page is first rendered, it fails with a 500 Internal Server Error and an opaque stack trace that does not mention the declaration block as the cause.

## Environment

- Grails: 7.0.7
- GORM: 7.0.7
- Spring Boot: 3.5.10
- Groovy: 4.0.30
- JDK: 17

