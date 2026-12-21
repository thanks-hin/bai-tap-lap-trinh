#include <stdio.h>
int main()
{
	int start,end,i,n,sum;
	
	printf("Input the starting range of number: ");
	scanf("%d",&start);
	printf("Input the ending range of number: ");
	scanf("%d",&end);
	printf("The Perfect numbers within the given range: ");
	
	for (n = start; n <= end; n++)
	{
		sum = 0;
		for (i = 1; i <= n/2; i++)
		{
			if (n % i == 0)
				sum += i;
		}
		if (sum == n)
			printf("%d ",n);
	}
	
}

