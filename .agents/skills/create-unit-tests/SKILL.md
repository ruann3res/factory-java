---
name: create-unit-tests
description: Create or improve fast, independent, repeatable, self-validating and timely Java unit tests using JUnit 5, Mockito, Test Data Builders, fixtures and parameterized tests. Use for new behavior, regression tests and unit test refactoring.
---

# Create Unit Tests

## Discover

- Read the relevant production class, its contracts and nearest tests. Inspect pom.xml for available JUnit, Mockito, assertion and test plugins before selecting APIs.
- Identify observable behavior, invariants, branches, boundaries, failure modes and externally visible side effects. Do not test implementation details merely to raise coverage.
- Reuse existing test conventions and fixtures; do not scan the entire repository or add dependencies without justification.

## FIRST principles

| Principle | Required behavior |
| --- | --- |
| Fast | Test in memory without Spring context, database, broker, network, Docker or Thread.sleep. Run focused tests first. |
| Independent | Each test creates its own subject and mutable state; no execution order, shared mutable fixtures or inter-test dependency. |
| Repeatable | Use deterministic data, fixed UUIDs and timestamps when relevant, controlled clocks and explicit stubs. Avoid uncontrolled randomness, time, locale or environment dependencies. |
| Self-validating | Use precise assertions and relevant interaction verification; no manual log inspection, empty tests or swallowed exceptions. |
| Timely | Add tests with behavior changes; for a bug, reproduce the failure before fixing when feasible. Prefer red-green-refactor for new behavior. |

## Test doubles and data

- Mock external boundaries (repository, gateway, publisher) when exercising a use case. Use real domain models, value objects and DTOs.
- Prefer MockitoExtension and strict stubs. Construct the subject explicitly with constructor injection; do not use @SpringBootTest, @MockBean or reflection to inject private fields for unit tests.
- Stub only dependencies used by the scenario. Verify meaningful calls, arguments or absence of prohibited side effects; avoid verifying every internal interaction or blanket verifyNoMoreInteractions.
- Use direct constructors or small factory methods for simple data. Use a Test Data Builder when repeated setup or optional variations obscure the scenario.
- Builders must return fresh valid objects, have deterministic defaults, allow explicit overrides and live in src/test/java. Prefer nested or package-local builders initially; extract shared fixtures only when reused and cohesive.
- Do not mock value objects or the class under test. Prefer a fake over a mock for reusable stateful behavior when the fake faithfully implements the contract. Test adapters against real or controlled infrastructure separately.

## Implement

- Use JUnit 5 @Test, @Nested and @ParameterizedTest when they improve clarity. Use descriptive names such as shouldRejectDuplicateEmail.
- Arrange, Act, Assert. Keep one coherent behavior per test. Assert returned values, state changes, exception type and meaningful side effects.
- Cover happy path, relevant invalid input, boundary cases, missing data, duplicate/conflict and integration failure behavior as applicable. Do not invent requirements.
- For exceptions use assertThrows (or existing assertion library); confirm that invalid operations do not persist or publish when the contract requires it.
- Test domain invariants without mocks. Test use cases with output ports mocked. Keep HTTP serialization, JPA mappings and broker semantics in dedicated adapter/integration tests.
- Avoid excessive mocking, spies, static mocks, private-method tests, brittle interaction ordering and fixture classes per endpoint.

## Validate

- Run the targeted test, e.g. `bash ./mvnw -B -ntp -Dtest=UserUseCaseTest test`, using the actual class name and project conventions.
- For regressions, verify the test fails for the expected reason before the fix when feasible. Ensure it passes afterward.
- Run repository verification (`bash scripts/verify.sh`) after focused tests. Inspect actual test counts and failures; do not claim coverage or success without evidence.
- Never weaken assertions, skip tests or change business behavior solely to make a test pass.
- Report changed files, scenarios covered, actual commands/results and any untested risks.

## Example: use case test with mock and builder

Illustrative pattern; adapt names and signatures to the existing repository.

```java
@ExtendWith(MockitoExtension.class)
class UserUseCaseTest {

    @Mock UserRepository repository;
    @Mock EventPublisher publisher;

    private UserUseCase useCase;

    @BeforeEach
    void setUp() {
        useCase = new UserUseCase(repository, publisher);
    }

    @Test
    void shouldRejectDuplicateEmailWithoutSavingOrPublishing() {
        var input = new UserInputBuilder().build();
        when(repository.existsByEmail(input.email())).thenReturn(true);

        assertThrows(UserException.AlreadyExists.class,
            () -> useCase.create(input));

        verify(repository, never()).save(any());
        verifyNoInteractions(publisher);
    }

    @Test
    void shouldCreateUserAndPublishCreatedEvent() {
        var input = new UserInputBuilder()
            .withEmail("ana@example.test")
            .build();

        when(repository.existsByEmail(input.email())).thenReturn(false);
        when(repository.save(any(User.class)))
            .thenAnswer(invocation -> invocation.getArgument(0));

        var result = useCase.create(input);

        assertNotNull(result.id());
        assertEquals(input.name(), result.name());
        assertEquals(input.email(), result.email());

        verify(repository).save(argThat(user ->
            user.id().equals(result.id()) &&
            user.email().equals(input.email())));
        verify(publisher).publish(argThat(event ->
            event instanceof UserEvent.Created created &&
            created.userId().equals(result.id())));
    }

    private static final class UserInputBuilder {
        private String name = "Ana";
        private String email = "ana@example.test";

        UserInputBuilder withEmail(String value) {
            email = value;
            return this;
        }

        UserDTO.Create build() {
            return new UserDTO.Create(name, email);
        }
    }
}
```

The example checks generated IDs by relationship rather than exact random value; use an injected Clock or ID source when exact generated values are part of the behavior under test. Do not introduce new production abstractions solely for incidental test data.
