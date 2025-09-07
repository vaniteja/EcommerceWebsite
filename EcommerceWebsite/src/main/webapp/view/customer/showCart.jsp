<!DOCTYPE html>
<%@page import="java.util.List"%>
<%@page import="com.example.dao.CartDAO"%>
<%@page import="com.example.model.Product"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.example.model.Customer"%>
<%@page import="com.example.dao.ProductDAO"%>
<%@page import="com.example.model.Cart"%>
<html lang="en">
<head>
    <!-- Include your header and styles -->
    <jsp:include page="headers.jsp"/>
    
    <style>
        body {
            background-color: #f1f3f5;
        }

        .cart-container {
            margin-top: 60px;
        }

        .cart-card {
            background-color: #fff;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
            padding: 25px;
            margin-bottom: 30px;
            animation: fadeInUp 0.8s ease-in-out;
        }

        .product-img {
            width: 100%;
            max-width: 120px;
            height: auto;
            border-radius: 10px;
            object-fit: cover;
        }

        .product-title {
            font-size: 1.4rem;
            font-weight: 600;
            color: #212529;
        }

        .product-price {
            font-size: 1.3rem;
            color: #0d6efd;
            font-weight: 600;
        }

        .quantity-selector {
            width: 90px;
        }

        .btn-checkout {
            background-color: #198754;
            color: white;
            font-weight: 500;
            transition: all 0.3s ease-in-out;
        }

        .btn-checkout:hover {
            background-color: #157347;
        }

        @keyframes fadeInUp {
            from {
                transform: translateY(30px);
                opacity: 0;
            }
            to {
                transform: translateY(0);
                opacity: 1;
            }
        }

        .empty-cart {
            text-align: center;
            padding: 60px;
            font-size: 1.4rem;
            color: #6c757d;
        }
    </style>
    
    <script>
    
    function changeQuantity(totalProducts,slno, productCost, discountAmount){
    	//alert("slno:" + slno +", " + productCost +", " + discount);
    	
    	
    
    	let qty = parseInt(document.getElementById("qty"+slno).value);
    	console.log("qty=" + qty);
    	
    	let productCost1 = (qty * productCost);
    	document.getElementById("productCost"+slno).innerHTML = productCost1;
    	
    	let finalCost = (qty * productCost);  - (qty * discountAmount);
    	document.getElementById("discountAmount"+slno).innerHTML = ""+(qty * discountAmount);
    	
    	document.getElementById("finalCost"+slno).innerHTML = ""+finalCost;
    	
    	let totalProductsCost = 0;
    	let totalDiscountAmount = 0;
    	let payableAmount = 0;
    	for(let i=1; i<=totalProducts; i++){
    		console.log('inside loop...');
    		let productCost = parseInt(document.getElementById('productCost'+i).innerHTML);
    		totalProductsCost += productCost;
    		
    		let discountAmount = parseInt(document.getElementById('discountAmount'+i).innerHTML);
    		totalDiscountAmount += discountAmount;
    		
    		let finalCost = parseInt(document.getElementById('finalCost'+i).innerHTML);
    		payableAmount += finalCost;
    		
    	}
    	
    	document.getElementById("totalProductsCost").innerHTML = "" + totalProductsCost; 
    	document.getElementById("totalDiscountAmount").innerHTML = "" + totalDiscountAmount; 
    	document.getElementById("payableAmount").innerHTML = "" + payableAmount; 
    	
    	
    	
    }
    
    </script>
    
</head>
<body>
<%
Cart cart = (Cart) session.getAttribute("cart");
Customer customer = (Customer)session.getAttribute("customer");
if(customer == null) {  //customer not login
	response.sendRedirect("/EcommerceWebsite/view/customer/CustomerLogin.jsp");
}

ProductDAO dao = new ProductDAO();
ArrayList<Product> pList = dao.getAllProducts();
%>

<div class="container cart-container">
   
   <%
   	CartDAO catDAO = new CartDAO();
    List<Cart> clist = catDAO.getAllItems();
   %>
   <form name='f1' method='post' action='payment.jsp'>
    <table class="table table-striped">
    <thead>
      <tr>
        <th>#Slno</th>
        <th>SelectedDate</th>
        <th>Product</th>
        <th>Quantity</th>
        
        <th>Actions</th>
      </tr>
    </thead>
    <tbody>
    
    <%
    int slno=0;
    double totalProductsCost = 0.0, totalDiscountAmout=0.0, payableAmount=0.0;
    int totalProducts = clist.size();
 	for(Cart c :  clist){
 		slno++;
 		%>
    	<tr>
    		<td><%=slno%></td>
    		<td><%=c.getSelectedDate()%></td>
    		<td><%=c.getProductcode()%>
    		<%
    			ProductDAO dao1 = new ProductDAO();
    			Product product = dao1.getProductByProductCode(c.getProductcode());
    			
    		%>
    		
    		<img src="/uploads/<%=product.getProductImage1() %>" style="width:100px;height=100px">
    		<br>
    		Product Code : <%=product.getProductCode() %>
    		<br>
    		Product Name : <%=product.getProductName() %>
    		<br>
    		Description : <%=product.getDescription() %>
    		<br>
    		Product Cost : <%=product.getCost() %>
    		</td>
    		
    		<td>
    		<%
    		double discountAmount= product.getDiscount()/100.0* product.getCost();
    		%>
    			<input type="number" id="qty<%=slno%>" name="qty<%=slno%>" value="1" onchange="changeQuantity(<%=totalProducts%>,<%=slno%>, <%=product.getCost()%>,<%=discountAmount%>)">
    		
    		</td>
    		
    		<td>
    		
    		<br>
    		Product Cost : <span id='productCost<%=slno%>'><%=product.getCost() %></span>
    		Discount : <%=product.getDiscount() %>% - 
    		<%
    			
    			out.println("<b><span id='discountAmount" + slno +"'>" + discountAmount +"</span>");
    			double finalCost = product.getCost() - discountAmount;
    	
    			out.println("<br>Final Cost:<span id='finalCost"+slno+"'>" + finalCost +"</span></b>");
    			
    			totalProductsCost += product.getCost();
    			totalDiscountAmout += discountAmount;
    			payableAmount += finalCost;
    		%>
    		
    		</td>
    		
    		
    		<td>
    		<A href="/EcommerceWebsite/deleteCartItem?cartId=<%=c.getCartId() %>" class="btn btn-sm btn-danger">Delete</A>
    		
    		</td>
    	</tr>	
    <%}
 	%>
 	<tr>
 		<td colspan="4" align="right">
 		<b>
 		Products Cost: <span id='totalProductsCost'><%=totalProductsCost %></span>
 		<br>Products Discount: <span id='totalDiscountAmount'><%=totalDiscountAmout %></span>
 		<br>Payable Amount: <span id='payableAmount'><%=payableAmount %></span>
 		</b>
 		
 		</td>
 		<td>&nbsp;</td>
 	</tr>
 	
 	
 	    </tbody>
   </table>
    <center>
    <input type='submit' name='submit' value='MAKE PAYMENT' class ='btn btn-lg  btn-primary'>
    </center>
   </form>
   
   
   
      
</div>
</div>
<br><br><br>
</body>
</html>
