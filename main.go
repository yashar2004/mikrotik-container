package main

import (
	"github.com/labstack/echo/v4"
	"github.com/labstack/echo/v4/middleware"
)

func main() {
	e := echo.New()

	e.Use(middleware.Logger())
	e.Use(middleware.Recover())

	e.GET("/", func(c echo.Context) error {
		return c.JSON(200, map[string]string{"message": "hello world"})
	})

	e.GET("/health", func(c echo.Context) error {
		return c.JSON(200, map[string]string{"status": "ok"})
	})

	e.POST("/echo", func(c echo.Context) error {
		body := map[string]interface{}{}
		c.Bind(&body)
		return c.JSON(200, body)
	})

	go func() {
		e.Logger.Fatal(e.Start(":1323"))
	}()

	e.Logger.Fatal(e.StartTLS(":8443", "cert.pem", "key.pem"))
}
