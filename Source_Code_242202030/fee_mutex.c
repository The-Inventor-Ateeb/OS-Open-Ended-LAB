/* fee_mutex.c
   Same fee-deposit program, but the shared balance is
   protected with a mutex so only one thread updates it at a time */
#include <stdio.h>
#include <pthread.h>

#define DEPOSITS 5000000

long balance = 0;
pthread_mutex_t lock = PTHREAD_MUTEX_INITIALIZER;

void *deposit_fee(void *arg)
{
    for (long i = 0; i < DEPOSITS; i++) {
        pthread_mutex_lock(&lock);      /* enter critical section */
        balance = balance + 1;
        pthread_mutex_unlock(&lock);    /* leave critical section */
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
