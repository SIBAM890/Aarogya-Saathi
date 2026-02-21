const { OpenAI } = require('openai');
const { OPENAI_API_KEY } = require('../config/env');

const openai = new OpenAI({ apiKey: OPENAI_API_KEY });

const analyzeSymptoms = async (symptoms) => {
    try {
        const prompt = `
      You are an AI healthcare assistant for rural India. 
      Analyze the following symptoms provided by a user: "${symptoms}".
      
      Requirements:
      1. Detect severity (Low/Med/High).
      2. Ask 2-3 simple follow-up questions in plain language.
      3. Avoid medical jargon.
      4. Provide general first-aid/recommendations.
      5. Output MUST be clean JSON in this format:
      {
        "analysis": "string",
        "severity": "Low|Med|High",
        "followUpQuestions": ["q1", "q2"],
        "recommendations": ["r1", "r2"]
      }
    `;

        const response = await openai.chat.completions.create({
            model: "gpt-3.5-turbo",
            messages: [{ role: "user", content: prompt }],
            response_format: { type: "json_object" }
        });

        return JSON.parse(response.choices[0].message.content);
    } catch (error) {
        console.error('AI Error:', error);
        // Fallback response for offline/error cases
        return {
            analysis: "Unable to complete AI analysis. Please stay hydrated and rest.",
            severity: "Med",
            followUpQuestions: ["How long have you felt this way?", "Do you have a fever?"],
            recommendations: ["Consult a local health worker (ASHA) if symptoms persist.", "Rest and drink plenty of water."]
        };
    }
};

module.exports = { analyzeSymptoms };
