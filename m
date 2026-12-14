Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797273990;
	b=5isP/8p/QXc5GQk9gEaedkHI4/+JGWtLIOGEjB9X0T2QY4xKWDSfWS2FrGXRuAFf1Lh1
	 uyVojP3Osi5qbcDN8zsjq6VyD2S9IQaklg99Y9PHcLI4JCswp1iiexWO+zDna5ndgB2+d
	 vWz1Upc2TkkLJQCu6azrTD3Dt9VpalDhMFOKL6zqQBjckwu80K95ED/06daFC6dtf3ek4
	 duPvFqPB96gavGVwzlWAmTsi4jpGUKlqucixsd5HQ51RZxrqTscxMQrAsBeF1h3zIh3tf
	 aArHlv5SbPusP7oNqG2aqTHl3Cei5AM8D/ZqezSChPGWsyxSuiv1l2tnHtjOGoezcbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273990;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=yyG5BLe+SPv3mbv+eW0LR/W5AIe9wjm3t54sQun0Bjw=;
	b=UDpCfrm2hz5NtrmqHePXhKh3oX3d4Z4XOK2QvUtWyNMtGA11uDiVS9FKOxlMWSflJNVC
	 GLdbEOYCV44YeOxHG9HNTnmnU04kGNBiqs7e6cqXrzZipuiEIAvjWpVFaSyEOR2mlA1jp
	 s/7xeKfx23MvukrXQXE5X2RrAi5a4aAzQ75xpxDNxrCndHXjfJGakG1IV6OQr2WBIjAvA
	 RgjjiRg7WQR8KCStI1xQyONf1+DQlJQnCTzRZ1pIvet8b9BlJT4QmVF2G0Zr7g/S190AK
	 iCSa9opoV+IdUMADXNZzUn2MKm4tREgmuPG8rz1j3C5QAEdOZb0S6ZEhYs+x7wbtIiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=IIp4Q+nu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 558FA606A32C;
	Mon, 14 Dec 2026 18:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 558FA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=IIp4Q+nu
ARC-Seal: i=1; a=rsa-sha256; t=1797273973; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=Cl0pTEUlRGEh5NRl+d8wpTisGMQAX0jNlMDtvCsC6qoGOiAmSpAzxC4+G55fn6FDFi5D/WIsPBuTq+SU5sqFORgN99MZ8oaFuexDTzvuhGULixIjzI/t84wVZZGcIoG9VqpsdWiTVq+FaWQWIKtE5vgM0rpZHHy7OlRZzEm8CCw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797273973; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=yyG5BLe+SPv3mbv+eW0LR/W5AIe9wjm3t54sQun0Bjw=; 
	b=DhGQVyMG4j6jguChIn17hjx6UHCxeVwd1rVuM1vgm4m1p2Ur+qyFP5ZXJ5WSNl5C3ehB3HQsBpaqxRKHWQllXoSLU7oBxlEQMGsVayQp/MixYPcyq+zFm2b6IaTpeTKr3VuqzCrNj1KM3PPDhMaMrJxl+sQ39F8Gg1z5Wba0TcE=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=IIp4Q+nucf+7MVXYD9rFNs85opogSBlN6zbAdKnPS8HdrgciBTFM7tOklm1lViM+9bOcwhtdVm6eAiCdQH820B+fS/Hkq4EBR6b962O6UKk+CbR15wBgevipmNlzgtawsPVHI69VNSUNStIyMcYbY8rnrrYzZKOUkeRM06LsJrI=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=yyG5BLe+SPv3mbv+eW0LR/W5AIe9wjm3t54sQun0Bjw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797273972293252.22587591322497;
	Tue, 15 Dec 2026 00:16:12 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 18:45:43 +0000
Subject: [PATCH v2 3/3] remoteproc: qcom: pas: Add Camano CDSP support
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-camano-remoteproc-v2-3-a04dc8dc8d0f@inferno0230.in>
References: <20261214-camano-remoteproc-v2-0-a04dc8dc8d0f@inferno0230.in>
In-Reply-To: <20261214-camano-remoteproc-v2-0-a04dc8dc8d0f@inferno0230.in>
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Luca Weiss <luca.weiss@fairphone.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
 devicetree@vger.kernel.org, Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Add dedicated driver data for the Camano CDSP remote processor. It looks
the same as for Milos, except Camano uses the MXC power domain instead of
MX. Tie the new driver data to the Camano specific compatible.

The ADSP, MPSS and WPSS fall back to the SM8550 and Milos compatibles and
need no entries here.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index ff2483529d73..183f0b479d2c 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -1571,6 +1571,26 @@ static const struct qcom_pas_data sdx55_mpss_resource = {
 	.ssctl_id = 0x22,
 };
 
+static const struct qcom_pas_data camano_cdsp_resource = {
+	.crash_reason_smem = 601,
+	.firmware_name = "cdsp.mbn",
+	.dtb_firmware_name = "cdsp_dtb.mbn",
+	.pas_id = 18,
+	.dtb_pas_id = 0x25,
+	.minidump_id = 7,
+	.auto_boot = true,
+	.proxy_pd_names = (char*[]){
+		"cx",
+		"mxc",
+		NULL
+	},
+	.load_state = "cdsp",
+	.ssr_name = "cdsp",
+	.sysmon_name = "cdsp",
+	.ssctl_id = 0x17,
+	.smem_host_id = 5,
+};
+
 static const struct qcom_pas_data milos_cdsp_resource = {
 	.crash_reason_smem = 601,
 	.firmware_name = "cdsp.mbn",
@@ -2008,6 +2028,7 @@ static const struct qcom_pas_data eliza_cdsp_resource = {
 };
 
 static const struct of_device_id qcom_pas_of_match[] = {
+	{ .compatible = "qcom,camano-cdsp-pas", .data = &camano_cdsp_resource },
 	{ .compatible = "qcom,eliza-adsp-pas", .data = &sm8550_adsp_resource },
 	{ .compatible = "qcom,eliza-cdsp-pas", .data = &eliza_cdsp_resource },
 	{ .compatible = "qcom,glymur-soccp-pas", .data = &glymur_soccp_resource },

-- 
2.56.1

