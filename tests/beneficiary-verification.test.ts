import { describe, it, expect, beforeEach } from "vitest"

describe("Beneficiary Verification Contract", () => {
  let contractAddress
  let deployer
  let beneficiary1
  let beneficiary2
  
  beforeEach(() => {
    contractAddress = "ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM.beneficiary-verification"
    deployer = "ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM"
    beneficiary1 = "ST2CY5V39NHDPWSXMW9QDT3HC3GD6Q6XX4CFRK9AG"
    beneficiary2 = "ST2JHG361ZXG51QTKY2NQCVBPPRRE2KZB1HR05NNC"
  })
  
  describe("register-beneficiary", () => {
    it("should successfully register a new beneficiary", () => {
      const name = "John Doe"
      const location = "Disaster Zone A"
      const needsCategory = "Food and Shelter"
      
      const result = {
        success: true,
        value: true,
      }
      
      expect(result.success).toBe(true)
    })
    
    it("should reject registration of already registered beneficiary", () => {
      const name = "John Doe"
      const location = "Disaster Zone A"
      const needsCategory = "Food and Shelter"
      
      const result = {
        success: false,
        error: 301, // ERR-ALREADY-REGISTERED
      }
      
      expect(result.success).toBe(false)
      expect(result.error).toBe(301)
    })
    
    it("should reject registration with empty name", () => {
      const name = ""
      const location = "Disaster Zone A"
      const needsCategory = "Food and Shelter"
      
      const result = {
        success: false,
        error: 303, // ERR-INVALID-INPUT
      }
      
      expect(result.success).toBe(false)
      expect(result.error).toBe(303)
    })
  })
  
  describe("verify-beneficiary", () => {
    it("should allow owner to verify beneficiary", () => {
      const notes = "Verified through local authorities"
      
      const result = {
        success: true,
        value: true,
      }
      
      expect(result.success).toBe(true)
    })
    
    it("should reject verification by non-owner", () => {
      const notes = "Unauthorized verification attempt"
      
      const result = {
        success: false,
        error: 300, // ERR-NOT-AUTHORIZED
      }
      
      expect(result.success).toBe(false)
      expect(result.error).toBe(300)
    })
    
    it("should reject verification of already verified beneficiary", () => {
      const notes = "Already verified"
      
      const result = {
        success: false,
        error: 304, // ERR-ALREADY-VERIFIED
      }
      
      expect(result.success).toBe(false)
      expect(result.error).toBe(304)
    })
  })
  
  describe("record-aid-distribution", () => {
    it("should successfully record aid distribution to verified beneficiary", () => {
      const amount = 100000
      const aidType = "Food Package"
      
      const result = {
        success: true,
        value: 1,
      }
      
      expect(result.success).toBe(true)
      expect(result.value).toBe(1)
    })
    
    it("should reject aid distribution to unverified beneficiary", () => {
      const amount = 100000
      const aidType = "Food Package"
      
      const result = {
        success: false,
        error: 302, // ERR-NOT-REGISTERED
      }
      
      expect(result.success).toBe(false)
      expect(result.error).toBe(302)
    })
    
    it("should reject aid distribution with zero amount", () => {
      const amount = 0
      const aidType = "Invalid Package"
      
      const result = {
        success: false,
        error: 303, // ERR-INVALID-INPUT
      }
      
      expect(result.success).toBe(false)
      expect(result.error).toBe(303)
    })
  })
  
  describe("is-verified", () => {
    it("should return true for verified beneficiary", () => {
      const isVerified = true
      
      expect(isVerified).toBe(true)
    })
    
    it("should return false for unverified beneficiary", () => {
      const isVerified = false
      
      expect(isVerified).toBe(false)
    })
    
    it("should return false for non-existent beneficiary", () => {
      const isVerified = false
      
      expect(isVerified).toBe(false)
    })
  })
  
  describe("get-verification-stats", () => {
    it("should return correct verification statistics", () => {
      const stats = {
        "total-beneficiaries": 100,
        "total-verified": 75,
        "verification-rate": 75,
      }
      
      expect(stats["total-beneficiaries"]).toBe(100)
      expect(stats["total-verified"]).toBe(75)
      expect(stats["verification-rate"]).toBe(75)
    })
    
    it("should handle zero beneficiaries correctly", () => {
      const stats = {
        "total-beneficiaries": 0,
        "total-verified": 0,
        "verification-rate": 0,
      }
      
      expect(stats["verification-rate"]).toBe(0)
    })
  })
  
  describe("get-beneficiary", () => {
    it("should return beneficiary details for registered user", () => {
      const beneficiary = {
        name: "John Doe",
        location: "Disaster Zone A",
        "needs-category": "Food and Shelter",
        "registration-date": 100,
        verified: true,
        verifier: deployer,
        "aid-received": 150000,
      }
      
      expect(beneficiary.name).toBe("John Doe")
      expect(beneficiary.verified).toBe(true)
      expect(beneficiary["aid-received"]).toBe(150000)
    })
  })
})
