
This project is for building a static site that helps visualize the Czech national budget.

The output is a single scrollable page (index.html). At the top, one can write in their weekly taxes paid (in CZK). It defaults to 3372 Kč (the average weekly tax paid by a Czech citizen).

Below that, there is a list of government ministries. Each ministry has a progress bar showing the percentage of the budget allocated to it. It also shows the bank notes and notes that come to the ministry from the amount of taxes paid (the one that the user wrote in).

So the user can see that, for example, from the 3372 Kč they pay weekly, 1350 Kč goes to the Ministry of Labour and Social Affairs. And it's visualized as 1000 + 200 + 100 + 50 (three banknotes and a 50 Kč coin). Below each ministry, you get a breakdown of where the money goes, but it's again in the form of small amounts (e.g. 86 Kč goes to Věda a vysoké školy, etc.).

We of course also list the actual budget numbers (e.g. 757.99 billion Kč for the Ministry of Labour and Social Affairs, etc.), but these are in smaller font, just for checking.

The site is static except for the input field at the top, which updates the numbers and visualizations below. It should work offline, so no API calls to the internet, etc.

Please use the JASPR.md file for reference when working on this project. (It's a copy of https://jaspr.site/llms.txt.)
