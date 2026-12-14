Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797239858;
	b=Tr+vEdu4iRgiFb11+mmM2rvQ6SWXrGD6AtInpot6MCDGqcfGC0H/k962TzVA+r2teEf1
	 3whvCSIBQ5Ef3sk+nzlLtjOkp6oBK9/jhgB6Up+NtWFszimkPsA1LN0YKMsmClEiFErRO
	 Zl0bH9Bs1acoK7mAF9Xhc6nKQ+gKFi7amPf8lzVyXGwg25CUfN67PtnFEDJbCw84JqbKz
	 gnh5SJse6LIENOC1SkuR+QyJQNFLRE3hnLwqfXI8llkvxdnAGCAoPenKgokaW9mCVF4q8
	 CGcx7pw94t2DR6nTr1cbi4GWe8sGUOqpW8M0ACTwzQUscJJLxjtLi4+S0RmDbXgdvUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239858;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=yyG5BLe+SPv3mbv+eW0LR/W5AIe9wjm3t54sQun0Bjw=;
	b=CSeUkj4e2MGgawge/Mav/Gz6Vxcxko16j5TW0b5rnkaLCd6MRGE6x4wYPrBZmu+ZtRi1
	 /+Swv5UbV2gzQBBl+ujfEo6aKU8JoZFvbWMFIoKUWnh+d2PGvI4zs2r59P/ewN36JQuYR
	 uo85YpAWrXKl4HDmjMnfhkZ3d/Ekn0q6D/cKurg/J6Hq3P5s8u90ud1hH6QRaQHMdk8dA
	 RwuiQCLWmoCb97QjIbw3MQUs7/ouVVqV3MCqkdlUDyyOJlQae0NtJ+7exfjeMxvvFZ/sl
	 yGJ1YN9WZQdkQHpMVTK+jq29ASv/lXcipHREQvbAw4ou3TQpLkJXhMGR/h1SzbyCtcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=aOim3sTH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1951A606BF6A;
	Mon, 14 Dec 2026 09:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1951A606BF6A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=aOim3sTH
ARC-Seal: i=1; a=rsa-sha256; t=1797239840; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=C28mznaVkHWlgfW+Ni1iuKoPrrHLqd9lV++8W4DORzpkVUBWfS/liEDAlwcsy3QCQEeIintBTw25yaAlyJjRxzRfopclzos/ChIq/hCpwMqtQbf0o69zREtSUaVOt5TpwieyI8QGD5Mlo7H7TAFDqFieGG4clKFFHEK0k3NNMCI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797239840; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=yyG5BLe+SPv3mbv+eW0LR/W5AIe9wjm3t54sQun0Bjw=; 
	b=a+S0imqi1dbqrGyZ7y8OrG1jFGwP+mrGFS5iY6W738kNqyX1KVRE6GaCnL2PrXG/8yg/ydkhaEvRbhdFkgvd7jk/FMX9uNWpS7eNzrWhjxhLNtK1e5+EjlvIGh3yOue2N9skzgV8qgZmZubNo18rx1lw0Ow9XmjmqXsLu0cxeQU=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=aOim3sTHnFxFSyGt0SWJRMaTt+EEYtngnxkw1ttqv4LXC/ABc5C6j5m/ItpR8rC123EgR6Z+zPLApgGCZc5VjDRB7+O/F3h/lD3UPzL4RnFkQ6Ky+/OP5PxRRpljQVjAqEWDaCaAHPdej7EoXBOgs0cbS0FOqpoO+/9ubfiJcCo=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=yyG5BLe+SPv3mbv+eW0LR/W5AIe9wjm3t54sQun0Bjw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797239838621233.31240891031257;
	Mon, 14 Dec 2026 14:47:18 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 09:17:11 +0000
Subject: [PATCH 3/3] remoteproc: qcom: pas: Add Camano CDSP support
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
Message-Id: <20261214-camano-remoteproc-v1-3-baa2d65934cd@inferno0230.in>
References: <20261214-camano-remoteproc-v1-0-baa2d65934cd@inferno0230.in>
In-Reply-To: <20261214-camano-remoteproc-v1-0-baa2d65934cd@inferno0230.in>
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

