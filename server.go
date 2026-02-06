package main

import (
	"fmt"
	"net/http"
)

type Server struct {
	message string
}

func NewServer() *Server {
	return &Server{
		message: "Hola Mundo con Echo",
	}
}

func (s *Server) Start() {
	fmt.Println(s.message)

	http.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Content-Type", "text/plain; charset=utf-8")
		_, _ = fmt.Fprintf(w, "Hola Mundo")
	})

	fmt.Println("Servidor escuchando en http://localhost:80")
	_ = http.ListenAndServe(":80", nil)
}
