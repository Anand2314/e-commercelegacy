Hello ${userName},

Your order status has been updated!

Product  : ${productName}
Price    : ${price}
Status   : ${status}

<#if status == "SHIPPED">
Your order is on the way. Please wait for delivery.
</#if>

<#if status == "DELIVERED">
Your order has been delivered. Thank you for shopping with FlexiShop!
</#if>

Thank you,
FlexiShop Team
