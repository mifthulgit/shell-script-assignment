#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <signal.h>
#include <sys/wait.h>

// Signal Handler function for the Parent
void handle_signal(int sig) {
    if (sig == SIGTERM) {
        printf("\n[Parent] Received SIGTERM (Termination Signal) from first child!\n");
    } else if (sig == SIGINT) {
        printf("\n[Parent] Received SIGINT (Interrupt Signal) from second child!\n");
        printf("[Parent] Cleaning up and exiting gracefully...\n");
        exit(0);
    }
}

int main() {
    pid_t child1, child2;
    pid_t parent_pid = getpid();

    // Register signal handlers
    signal(SIGTERM, handle_signal);
    signal(SIGINT, handle_signal);

    printf("Parent Process (PID: %d) is now running indefinitely...\n", parent_pid);

    // First Child: Sends SIGTERM after 5 seconds
    if ((child1 = fork()) == 0) {
        sleep(5);
        printf("  [Child 1] Sending SIGTERM to Parent...\n");
        kill(parent_pid, SIGTERM);
        exit(0);
    }

    // Second Child: Sends SIGINT after 10 seconds
    if ((child2 = fork()) == 0) {
        sleep(10);
        printf("  [Child 2] Sending SIGINT to Parent...\n");
        kill(parent_pid, SIGINT);
        exit(0);
    }

    // Parent stays in an infinite loop
    while (1) {
        printf("[Parent] Still running...\n");
        sleep(2);
    }

    return 0;
}