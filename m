Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797059162;
	b=qk2kvlfyEy+oaPSzj/PBInMCn2so1PkuEXDznNgCq5e+owuIBAhhdTL7q5J8ry/oLkzV
	 /XKqogYqM/G5oT0L5kMB3P3TpiB92h1m93QBIoaRf+cu7oHv/R8FwWUexBQk+zSOHAw8V
	 JLHwe1X4E0NTVxcZy7PsxJS7+N5+9ZJ8Mol3AwYEkJGWjNPUpfsRd+JKURJR2JLjkUWxB
	 sj7Hm5TFnSSoqhkjxSiNMDr/byR2Hbbx7xQUkguFlT+LYJN75jGDXcW8F9oobTmviiOoU
	 GnJUFAb4EKx43pnsT+tSKg4Tzp1wfp1eUYpFtYEkDtjjm+zDPCcIEHeV8DsfXi9cIhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797059162;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=f23lyMcwMdjfwSLK4hxDJ2AmsrEhZmeF5SUWD9JG0L8=;
	b=m6uy79tnchVmiGPWPqhG7Ob0pjoUVAtNe2MI6fTfQdQuiy7h2wEnk59cWfjhEkUYbWAm
	 xnoK7l5pppOF5lCP/vEyzdCSyswAZt0KuWWWM3HLGADxnuP+1PbAhJ8Y1qqrq3+D0m0JE
	 xtpcEwb7gegSaUeaxctkzNE+O3sd7YcuCUpJ130arhAXv5lTMwmOh0cvcN18vmkqOny/K
	 5pWoseF8yeKyW9JZie8wYTr5bxJd0LaWZbmlfIPrPomEdNoacKY8HMeaIJks05Ugb86Gk
	 sPMum1YjsdSBjzNHhbzrDPI1PM4d89NttdwjCrnFP9b0H3HgQ6k8sDfcqP73ErHx8XQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8OBtiUL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB7DB606A335;
	Sat, 12 Dec 2026 07:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8OBtiUL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797059161;
	b=xXNu9kb7CHZQzYZQUQbXNAeySZqFadl/bSEaRPup+gOjTpgbOUkSwNU4FlGpTcSNzXNp
	 CgSXu9MsOE8c7TELKEEaxgZoSPqyuBXkqma2hfUQtm3qeQeVVIuyr6brqx3sMuL2gZX/i
	 vMnOVepYIi2d9+UbiUglfpLgT9breiCzCW13CvHDeWeE5qfRYA9IcGE20pU0P9lZvC4+o
	 /H+9uxQ1mdCnufUOAEF8jUos9Hf8JlnxTr1ginLlU3/wHrtSJsebNDO4ubOIBuALS+gyM
	 WrY/nrYlPOOzoYZ4hDIDbGSd/X2p4ABvhrQnGtJJfYMzicOf0zfHcEEbxF935okslOg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797059161;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=f23lyMcwMdjfwSLK4hxDJ2AmsrEhZmeF5SUWD9JG0L8=;
	b=NwWueWzzT5VvE835zSb1zU5YDwGAFfb7cgpppDw79HmUBbquKd72pFgtiYbvJ6hFGCuw
	 dT2bp3x0ABRs7GqjVkGlX07twZOeRfjUmBTgUWNfIn3Yx329JZ165KX0O/8Sco6RwFBUS
	 Ts389ciuLgSmGuPKvV6Ie/9wk9x/RYGptlstEn8SIPIWm1PFfb1gnYfeAQdMIwZIYsYXE
	 rbdxOOoolxcGOj2HX/5TeD3gnbUMcQIDanZvZTfMJRqPFyCCIsGACAqyeaeq9wXaT0UNs
	 qdieXDvjFx4R1U6xag1+UaWNSaNJht8XshQJ9kMNvd8MrV8bQ3O3Z9qERXnMA4Mlztg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A5891F01565;
	Sat, 12 Dec 2026 07:06:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797059161;
	bh=f23lyMcwMdjfwSLK4hxDJ2AmsrEhZmeF5SUWD9JG0L8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=V8OBtiULv5afkc1UeVvi0TLvqEoBV5x/YRXj2HwWtk6hxf17RUkHn2qLsrwPZ+232
	 DwoGpIBy+Ppb642ps9z0MM5WjYTVxmSTEUnL7AbybgHcpHrGszE4mhbCq4PBRCds+Y
	 U10J4gSViy7xW/M8JXrhnTxHPpEDXBHRokCdGd5ypVLzhPef9x6ZyYB/k6/N9gZDeK
	 KCGnZHdyWPZiBfNLTrylbdQ1MyCVfgGe7cEXPBm2MG4kM1G9laHBec1fhOOvU+6tp0
	 BevZPtxeajbd0s66MuHsgtlLJYBhIm5m7r+RGBELG4o6jZjt1NUWLGwHpN7jT9uKH0
	 8BVSfFaPa3t6A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A797352D0E;
	Sat, 12 Dec 2026 07:06:00 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Sat, 12 Dec 2026 08:06:00 +0100
Subject: [PATCH v2 2/3] remoteproc: qcom_q6v5_pas: Add MSM8937 ADSP
 compatible
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-msm8937-adsp-v2-2-ea68e838b441@proton.me>
References: <20261212-msm8937-adsp-v2-0-ea68e838b441@proton.me>
In-Reply-To: <20261212-msm8937-adsp-v2-0-ea68e838b441@proton.me>
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Abel Vesa <abelvesa@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797059158; l=1038;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=DOUSZ6s3R02WW553YAcOQRcqMLakydtWe2BFQWd1qX8=;
 b=8tNdswB61tKNfPownCtB5M/vWySCOlRC/uLBXYKIHGgBdWvSLqCiw9ZRNaxNb3WWmbTQIweWV
 dKc5mgcs+YFAvTtH6YpiMsv5d2fngOMKisXFzDmiPsVBdOLEIqsL2kL
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Add qcom,msm8937-adsp-pil mapping to msm8996_adsp_resource.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index e7dfad27e..afd8126f8 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -2000,6 +2000,7 @@ static const struct of_device_id qcom_pas_of_match[] = {
 	{ .compatible = "qcom,milos-mpss-pas", .data = &sm8450_mpss_resource },
 	{ .compatible = "qcom,milos-wpss-pas", .data = &sc7280_wpss_resource },
 	{ .compatible = "qcom,msm8226-adsp-pil", .data = &msm8996_adsp_resource },
+	{ .compatible = "qcom,msm8937-adsp-pil", .data = &msm8996_adsp_resource },
 	{ .compatible = "qcom,msm8953-adsp-pil", .data = &msm8996_adsp_resource },
 	{ .compatible = "qcom,msm8974-adsp-pil", .data = &msm8996_adsp_resource },
 	{ .compatible = "qcom,msm8996-adsp-pil", .data = &msm8996_adsp_resource },

-- 
2.56.1


