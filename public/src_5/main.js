case 5:
      try {
        // Dynamically import the PS5-specific module
        const ps5 = await import("./ps5/userland.mjs");
        
        // Execute the main entry point defined in that module
        await ps5.main();
      } catch (err) {
        logger.error("Failed to load PS5 module:", err);
      }
      break;
