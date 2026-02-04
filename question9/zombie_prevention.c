#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>

int main() {
    int num_children = 3;
    pid_t pid;

    printf("Parent Process (PID: %d) starting...\n", getpid());

    for (int i = 0; i < num_children; i++) {
        pid = fork();

        if (pid < 0) {
            perror("Fork failed");
            exit(1);
        }

        if (pid == 0) {
            // Child Process logic
            printf("  [Child]  PID: %d created. Working...\n", getpid());
            sleep(2); // Simulate work
            printf("  [Child]  PID: %d exiting.\n", getpid());
            exit(0);
        }
    }

    // Parent cleans up (reaps) children to prevent zombies
    printf("\nParent waiting to clean up children...\n");

    for (int i = 0; i < num_children; i++) {
        int status;
        pid_t cleaned_pid = wait(&status); // This reaps the zombie

        if (WIFEXITED(status)) {
            printf("[Parent] Cleaned up Child PID: %d (Exit Status: %d)\n", 
                    cleaned_pid, WEXITSTATUS(status));
        }
    }

    printf("\nAll children reaped. Parent exiting safely.\n");
    return 0;
}