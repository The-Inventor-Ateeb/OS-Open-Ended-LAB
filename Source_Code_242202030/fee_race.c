/* fee_race.c
   Two threads update the same student account balance
   WITHOUT any synchronization (race condition demo) */
#include <stdio.h>
#include <pthread.h>

#define DEPOSITS 5000000      /* deposits made by each thread */

long balance = 0;             /* shared student account balance */

void *deposit_fee(void *arg)
{
    for (long i = 0; i < DEPOSITS; i++) {
        balance = balance + 1;    /* critical section - not protected */
    }
    return NULL;
}

int main(void)
{
    pthread_t t1, t2;

    pthread_create(&t1, NULL, deposit_fee, NULL);
    pthread_create(&t2, NULL, deposit_fee, NULL);

    pthread_join(t1, NULL);
    pthread_join(t2, NULL);

    printf("Expected final balance : %d\n", 2 * DEPOSITS);
    printf("Actual final balance   : %ld\n", balance);
    return 0;
}
