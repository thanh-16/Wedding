# ADR-003: Integration of Google Gemini LLM API for AI Wording Assistant

## Status
**Accepted**

## Date
2026-07-27

## Context
Couples often struggle to write personalized wedding invitation cards, schedule descriptions, and post-wedding thank-you notes. Different guest categories (e.g. strict elders, close childhood friends, formal business colleagues) require drastically different wording tones (e.g. Trang trọng, Ấm áp/Gần gũi, Hài hước).

The InviteMe platform needs an automated AI Assistant module to generate customized Vietnamese wording variations on demand without introducing prohibitive API costs or latency.

## Decision
We decided to integrate **Google Gemini API (via Official Java SDK / REST)** with pre-engineered system prompt templates:

1. **Prompt Engineering Engine**: Structured system prompts with strict input variables (`guest_relationship`, `tone`, `event_details`, `gift_status`).
2. **Asynchronous Generation**: API requests are executed asynchronously in Spring Boot using WebClient to avoid blocking main application worker threads.
3. **Structured Output Enforcement**: Gemini responses are formatted using JSON Schema mode to guarantee clean, parsed outputs ready for direct injection into template text fields.

## Alternatives Considered

### Alternative 1: Static Pre-Written Template Library
- **Pros**: Zero API cost, instant response time.
- **Cons**: Generic, rigid text options; lacks customization for individual guest names, specific memories, or unique gift contexts.
- **Rejected**: Fails to provide modern "Vibe" personalized experience.

### Alternative 2: OpenAI GPT-4o API
- **Pros**: High quality text generation.
- **Cons**: Significantly higher API token cost per request; potential quota limits for free sandbox tiers.
- **Rejected**: Gemini offers equal or superior performance for Vietnamese language nuanced wording at a highly cost-effective rate.

## Consequences

### Positive Consequences
- **High Guest Satisfaction**: Couples can instantly generate 3 unique wording variants per guest group in under 2 seconds.
- **Personalized Thank-You Notes**: Post-wedding thank-you notes dynamically incorporate guest attendance status and gift contributions.
- **Cost Efficiency**: Prompt caching and structured outputs minimize API token overhead.

### Negative / Trade-Off Consequences
- **External API Dependency**: Requires fallback handling if Gemini API experiences downtime or rate limits.
- **Content Moderation**: Must implement input sanitization to prevent prompt injection or inappropriate language generation.
