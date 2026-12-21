#include <stdio.h>
#include <stdbool.h>
#include <math.h>
bool isPrime (int n)
{
	int digit;
	if (n <= 1) return false;
	for (int i = 2; i <= sqrt(n); i++)
	{
		if (n % i == 0) return false;
	}
	return true;
}

bool isSuperPrime (int n)
{
	if (!isPrime(n)) return false;
	
	int i, temp = n, digit;
	while (temp > 0)
	{
		digit = temp % 10;
		if (!isPrime(digit)) return false;
		temp /= 10;
	}
	return true;
}

void sumSuperPrime (int n)
{
	int sum = 0, dem = 0; bool blank = true;
	for (int i = 2; i < n; i++)
	{
		if (isSuperPrime(i))
		{
			if (!blank)
				printf(" ");
			printf("%d",i);
			blank = false;
			sum += i;
			dem++;
		}
	}
	printf("\nd = %d, sum = %d",dem,sum);
}

int main()
{
	int n;
	scanf("%d",&n);
	sumSuperPrime(n);
}

