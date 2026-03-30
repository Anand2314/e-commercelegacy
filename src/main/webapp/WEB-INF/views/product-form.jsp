<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Add / Edit Product</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Poppins', sans-serif; background: #f5f6fa; min-height: 100vh; display: flex; justify-content: center; align-items: center; }
        .container { background: white; padding: 40px; border-radius: 16px; box-shadow: 0 4px 25px rgba(0,0,0,0.07); width: 480px; }
        h2 { font-size: 22px; font-weight: 700; color: #1a1a2e; margin-bottom: 25px; }
        h2 span { color: #6366f1; }
        .form-group { margin-bottom: 18px; }
        label { display: block; font-size: 12px; font-weight: 600; color: #888; margin-bottom: 6px; text-transform: uppercase; letter-spacing: 1px; }
        input[type="text"], input[type="number"] { width: 100%; padding: 11px 14px; border-radius: 10px; border: 1.5px solid #e0e0e0; font-size: 14px; font-family: 'Poppins', sans-serif; color: #333; transition: all 0.3s; }
        input[type="text"]:focus, input[type="number"]:focus { border-color: #6366f1; outline: none; box-shadow: 0 0 0 4px rgba(99,102,241,0.1); }
        input[type="file"] { width: 100%; padding: 10px; border-radius: 10px; border: 1.5px dashed #e0e0e0; font-size: 13px; font-family: 'Poppins', sans-serif; color: #555; background: #fafbff; cursor: pointer; }
        .preview { margin-top: 10px; }
        .preview img { width: 100%; max-height: 180px; object-fit: cover; border-radius: 10px; border: 1.5px solid #e0e0e0; }
        .btn-submit { width: 100%; padding: 13px; background: linear-gradient(135deg, #6366f1, #4f46e5); color: white; border: none; border-radius: 10px; font-size: 15px; font-weight: 600; font-family: 'Poppins', sans-serif; cursor: pointer; transition: all 0.3s; margin-top: 5px; }
        .btn-submit:hover { transform: translateY(-2px); box-shadow: 0 8px 20px rgba(99,102,241,0.4); }
        .btn-back { display: inline-block; margin-bottom: 20px; color: #888; text-decoration: none; font-size: 13px; }
    </style>
</head>
<body>
<div class="container">
    <a class="btn-back" href="${pageContext.request.contextPath}/products/list">← Back to Products</a>
    <h2><c:choose><c:when test="${product.id == 0}">Add <span>Product</span></c:when><c:otherwise>Edit <span>Product</span></c:otherwise></c:choose></h2>

    <form action="${pageContext.request.contextPath}/products/save" method="post" enctype="multipart/form-data">
        <input type="hidden" name="id" value="${product.id}"/>
        <input type="hidden" name="imagePath" value="${product.imagePath}"/>

        <div class="form-group">
            <label>Name</label>
            <input type="text" name="name" value="${product.name}" required/>
        </div>
        <div class="form-group">
            <label>Price</label>
            <input type="number" name="price" value="${product.price}" step="0.01" required/>
        </div>
        <div class="form-group">
            <label>Description</label>
            <input type="text" name="description" value="${product.description}"/>
        </div>
        <div class="form-group">
            <label>Category</label>
            <input type="text" name="category" value="${product.category}"/>
        </div>
        <div class="form-group">
            <label>Stock Quantity</label>
            <input type="number" name="stock" value="${product.stock}" min="0" required/>
        </div>
        <div class="form-group">
            <label>Product Image</label>
            <input type="file" name="imageFile" accept="image/*" onchange="previewImage(this)"/>
            <div class="preview">
                <c:if test="${not empty product.imagePath}">
                    <img id="imgPreview" src="${pageContext.request.contextPath}${product.imagePath}" />
                </c:if>
                <c:if test="${empty product.imagePath}">
                    <img id="imgPreview" style="display:none;"/>
                </c:if>
            </div>
        </div>

        <button type="submit" class="btn-submit">
            <c:choose><c:when test="${product.id == 0}">Add Product</c:when><c:otherwise>Update Product</c:otherwise></c:choose>
        </button>
    </form>
</div>
<script>
function previewImage(input) {
    var preview = document.getElementById('imgPreview');
    if (input.files && input.files[0]) {
        var reader = new FileReader();
        reader.onload = function(e) {
            preview.src = e.target.result;
            preview.style.display = 'block';
        };
        reader.readAsDataURL(input.files[0]);
    }
}
</script>
</body>
</html>
