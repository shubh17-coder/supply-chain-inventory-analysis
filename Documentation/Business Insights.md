# Supply Chain & Inventory: Summary of Insights

**Overview:** Revenue $3.08bn | Profit $612.92M (about 20% margin) | 2.22M units sold | 15,000 orders | 5.5 avg shipping days

## 1. Out-of-stock products
No product is frequently out of stock. Every product holds about 2.5x its reorder level (3.76M units in stock vs 1.5M reorder level), and there is 0.2%(32) Out of Stock category. The real issue is that 19.9% of items (2,983) are flagged Reorder Required, so stock is high overall but unevenly spread.

## 2. Suppliers with the most delays
Supplier E has the most delayed orders (1,224), followed by Supplier B (1,206) and Supplier A (1,204). The gap is tiny (delay rates 39.5% to 41.4%), so delays are company-wide, not caused by one supplier.

## 3. Highest-profit products
Camera ($67.29M) and Laptop ($62.30M) lead. Shoes and Phone earn the least. Electronics and Home Appliances together give about 81% of profit, and margins are about 20% in every category, so profit follows sales volume, not pricing.

## 4. Inventory optimization
- Restock Reorder Required items first: Camera, Tablet, AC and Laptop (largest gaps, highest sales).
- Move surplus stock to short items before buying more, since all products are overstocked in total.
- Add a safety buffer to reorder levels because 40% of deliveries run late.
- Limit purchases of low-profit, slower products like Shoes.

## 5. Impact of delivery delays on sales
Of 15,000 orders, 6,009 (40%) were delayed, 5,989 (40%) early and 3,002 (20%) on time. Delayed orders carry about $1.23bn, roughly 40% of revenue. Margin stays near 20% in every group, so there is no visible profit loss, but a large share of revenue is at risk from customer dissatisfaction and lost repeat business.

## 6. Other Insights
- **Electronics and Home Appliances give about 81% of revenue and profit.** Margins are about 20% in every category, so profit depends on volume, not pricing.

## Notes
- Delivery rule: 1-4 days Early, 5-6 On Time, otherwise Delayed.
- Inventory: Power BI counts records by Status; SQL compares total stock with total reorder level per product (Overstock = above 2x).
- No cancellation or return data, so delay impact is "revenue at risk," not confirmed lost sales.
