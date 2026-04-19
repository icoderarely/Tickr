package main

import (
	"log"

	"github.com/gin-gonic/gin"
	"github.com/icoderarely/Tickr/internal/config"
	"github.com/icoderarely/Tickr/internal/database"
)

func main() {
	cfg, err := config.Load()
	if err != nil {
		log.Fatalf("Failed to load configuration: %v", err)
	}

	database.ConnectDB(cfg.DatabaseURL)
	defer database.CloseDB()

	// router
	r := gin.Default()
	_ = r.SetTrustedProxies(nil)

	r.GET("/health", func(c *gin.Context) {
		// map[string]any{}
		c.JSON(200, gin.H{
			"message":  "Todo API is running!",
			"status":   "success",
			"database": "connected",
		})
	})

	_ = r.Run(":" + cfg.Port)
}
