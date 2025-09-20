<%@page import="com.example.model.Invoices"%>
<%@page import="com.example.dao.InvoicesDAO"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>ShopEasy - Invoice</title>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>


<style>
:root {
	--primary-color: #4e73df;
	--secondary-color: #1cc88a;
	--dark-color: #5a5c69;
	--light-color: #f8f9fc;
}

body {
	background-color: #f5f7fb;
	font-family: 'Nunito', sans-serif;
}

.invoice-container {
	background: white;
	padding: 2.5rem;
	border-radius: 15px;
	box-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 69, 0.15);
	max-width: 850px;
	margin: 3rem auto;
	border-top: 5px solid var(--primary-color);
}

.invoice-header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding-bottom: 1.5rem;
	border-bottom: 1px solid #e3e6f0;
	margin-bottom: 2rem;
}

.logo {
	font-size: 1.75rem;
	font-weight: 800;
	color: #2c3e50;
}

.logo-icon {
	margin-right: 10px;
	color: #e74c3c;
}

.logo span {
	color: #e74c3c;
}
.invoice-title {
	font-size: 1.75rem;
	font-weight: 700;
	color: var(--dark-color);
	margin: 0;
}

.invoice-status {
	padding: 0.5rem 1rem;
	border-radius: 0.35rem;
	font-weight: 600;
}

.status-paid {
	background-color: rgba(28, 200, 138, 0.1);
	color: var(--secondary-color);
}

.status-failed {
	background-color: rgba(231, 74, 59, 0.1);
	color: #e74a3b;
}

.section-title {
	font-size: 1.1rem;
	font-weight: 700;
	color: var(--dark-color);
	margin-bottom: 1rem;
	border-bottom: 1px solid #e3e6f0;
	padding-bottom: 0.5rem;
}

.card {
	border: none;
	border-radius: 0.35rem;
	box-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 69, 0.1);
}

.card-header {
	background-color: var(--light-color);
	border-bottom: 1px solid #e3e6f0;
	font-weight: 600;
}

.table th {
	border-top: none;
	font-weight: 600;
	color: var(--dark-color);
}

.invoice-total {
	font-size: 1.2rem;
	font-weight: 700;
	color: var(--primary-color);
}

.invoice-actions {
	display: flex;
	justify-content: space-between;
	margin-top: 2rem;
	padding-top: 1.5rem;
	border-top: 1px solid #e3e6f0;
}

.invoice-watermark {
	position: absolute;
	opacity: 0.05;
	font-size: 8rem;
	font-weight: 800;
	color: var(--primary-color);
	z-index: -1;
	top: 30%;
	left: 50%;
	transform: translate(-50%, -50%) rotate(-15deg);
}

@media print {
	body * {
		visibility: hidden;
	}
	.invoice-container, .invoice-container * {
		visibility: visible;
	}
	.invoice-container {
		position: absolute;
		left: 0;
		top: 0;
		width: 100%;
		box-shadow: none;
	}
	.invoice-actions {
		display: none;
	}
	.fas {
		margin-right: 10px;
	}
	
}
</style>
</head>
<body>
	<%
	long invoiceNumber = Long.parseLong(request.getParameter("invoiceNumber"));
	InvoicesDAO dao = new InvoicesDAO();
	Invoices invoiceDetails = dao.getInvoiceByNumber(invoiceNumber);

	if (invoiceDetails == null) {
	%>
	<div class="invoice-container text-center py-5">
		<div class="invoice-header justify-content-center">
			<div class="logo">
				<i class="fas fa-shopping-bag logo-icon"></i> <span>Shop</span>Easy
			</div>
		</div>
		<div class="py-4">
			<h1 class="invoice-title text-danger mb-3">
				<i class="fas fa-exclamation-circle"></i> Payment Failed
			</h1>
			<p class="lead text-muted mb-4">We couldn't process your payment.
				No invoice was generated.</p>
			<div class="alert alert-warning" role="alert">
				<i class="fas fa-info-circle me-2"></i> Please try again or contact
				our support team.
			</div>
			<a href="/EcommerceWebsite/view/employee/EmployeeOrders.jsp"
				class="btn btn-primary mt-3"> <i class="fas fa-arrow-left me-2"></i>
				Back to Orders
			</a>
		</div>
	</div>
	<%
	} else {
	String statusClass = "status-paid";
	String statusIcon = "fa-check-circle";
	if (invoiceDetails.getPaymentStatus().equalsIgnoreCase("Failed")) {
		statusClass = "status-failed";
		statusIcon = "fa-times-circle";
	}
	%>
	<div class="invoice-container position-relative">
		<div class="invoice-watermark">ShopEasy</div>

		<div class="invoice-header">
		
			<div class="logo"><i class="fas fa-shopping-bag logo-icon"></i> <span>Shop</span>Easy</div>
			<div>
				<h1 class="invoice-title">INVOICE</h1>
				<span class="invoice-status <%=statusClass%>"> <i
					class="fas <%=statusIcon%> me-2"></i><%=invoiceDetails.getPaymentStatus()%>
				</span>
			</div>
		</div>

		<div class="row mb-4">
			<div class="col-md-6 mb-4 mb-md-0">
				<h6 class="section-title">Invoice Details</h6>
				<div class="card">
					<div class="card-body">
						<p class="mb-1">
							<strong>Invoice No:</strong> #<%=invoiceDetails.getInvoiceNumber()%></p>
						<p class="mb-1">
							<strong>Order No:</strong> #<%=invoiceDetails.getOrderId()%></p>
						<p class="mb-1">
							<strong>Date:</strong>
							<%=invoiceDetails.getInvoiceDate()%></p>
					</div>
				</div>
			</div>

			<div class="col-md-6">
				<h6 class="section-title">Payment Details</h6>
				<div class="card">
					<div class="card-body">
						<p class="mb-1">
							<strong>Payment Method:</strong>
							<%=invoiceDetails.getCardType()%></p>
						<p class="mb-1">
							<strong>Card Ending:</strong> ••••
							<%=invoiceDetails.getCardNumber().substring(invoiceDetails.getCardNumber().length() - 4)%></p>
						<p class="mb-1">
							<strong>Status:</strong> <span class="<%=statusClass%>"><%=invoiceDetails.getPaymentStatus()%></span>
						</p>
					</div>
				</div>
			</div>
		</div>

		<div class="mb-4">
			<h6 class="section-title">Order Summary</h6>
			<div class="table-responsive">
				<table class="table table-bordered">
					<thead class="thead-light">
						<tr>
							<th>Description</th>
							<th class="text-end">Amount</th>
						</tr>
					</thead>
					<tbody>
						<tr>
							<td>Order #<%=invoiceDetails.getOrderId()%></td>
							<td class="text-end">$<%=invoiceDetails.getInvoiceAmount()%></td>
						</tr>
						<tr>
							<td class="text-end"><strong>Subtotal</strong></td>
							<td class="text-end">$<%=invoiceDetails.getInvoiceAmount()%></td>
						</tr>
						<tr>
							<td class="text-end"><strong>Tax</strong></td>
							<td class="text-end">$0.00</td>
						</tr>
						<tr>
							<td class="text-end"><strong>Total</strong></td>
							<td class="text-end invoice-total">$<%=invoiceDetails.getInvoiceAmount()%></td>
						</tr>
					</tbody>
				</table>
			</div>
		</div>

		<div class="alert alert-info">
			<i class="fas fa-info-circle me-2"></i> Thank you for shopping with
			ShopEasy. Your order is being processed.
		</div>

		<div class="invoice-actions">
			<a href="/EcommerceWebsite/view/employee/EmployeeOrders.jsp"
				class="btn btn-outline-secondary"> <i
				class="fas fa-arrow-left me-2"></i> Back to Orders
			</a>
			<div>
				<button onclick="window.print()"
					class="btn btn-outline-primary me-2">
					<i class="fas fa-print me-2"></i> Print Invoice
				</button>
				<button id="downloadInvoice" class="btn btn-primary">
					<i class="fas fa-download me-2"></i> Download PDF
				</button>
			</div>
		</div>
	</div>

	<script>
document.getElementById('downloadInvoice').addEventListener('click', function() {
    // In a real application, this would generate a PDF
    // For demo purposes, we'll show a success message
    Swal.fire({
        title: 'Download Started',
        text: 'Your invoice is being prepared for download.',
        icon: 'success',
        timer: 2000,
        showConfirmButton: false
    });
    
    // Simulate download (in real app, this would be a server request)
    setTimeout(() => {
        const link = document.createElement('a');
       link.href = '/EcommerceWebsite/view/invoices/ShopEasy-Invoice-<%=invoiceDetails.getInvoiceNumber()%>.pdf';
 // Replace with actual PDF URL in production
        link.download = 'ShopEasy-Invoice-<%=invoiceDetails.getInvoiceNumber()%>.pdf';
        document.body.appendChild(link);
        link.click();
        document.body.removeChild(link);
    }, 1500);
});
</script>
	<%
	}
	%>

</body>
</html>