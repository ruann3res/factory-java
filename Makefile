.PHONY: test verify architecture run
test:
	bash ./mvnw -B -ntp test
verify:
	bash scripts/verify.sh
architecture:
	bash ./mvnw -B -ntp -Dtest=ArchitectureTest test
run:
	bash ./mvnw spring-boot:run
