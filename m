Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144316;
	b=sBSfGMFho7haOgEDbN6PbmuR9D1DPGTV0zGh5sWStsnxUnQHOTNTYR4lM8LsD3r7YVik
	 V3v7iG1vvW/89xsw4Fl5F8f27ijdUXO0Vl7/D75QK/LuevQpO0r984JO7SX3gXxOeHNnu
	 KvRvrtOcd+Gt8+BiCyhbtBQiKwtiw1DtBCur/PodE5m2TFia8dxi2q2/sopUdHNI4p2iW
	 vxklmFOtnodPQ1OwTO443yG8odQpF+NqUXmO3PBNR4KsLQ860sW4cZYqLxG6OueMim/yW
	 Q6Zz51ARSmjnfLbEK6rwEG8pSAfCH0LIo/HpRx3FcpO/in++icuZsY5hexezTeGNHZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=NjZFLDrEyQR6bhePtETK2xkZM+GS4kGtZnybPp9fkwo=;
	b=329/ZKGDTe/qBLrLwotL8vv4Z8ssJQC/+AmxeeUhLMPW4/eABeDDrZ81tUUTyFKlKTD+
	 Zs8vkIB2NRWRbbDJEbM4IsIh1DTOori7RACecz9U+NJi+XrUjNo5ngEuFlLowbdVij8uh
	 VEzMa2gRctJYrnRM6uPb6eyJmIPIaJ1tkZNwTJmCfVPbvpyarQgUCbaq40cVavIsGxIMT
	 clGGtCB7Qxb/+ZmCK+BNXizEa+2nit53U2SiWFoV9tt8K1WE9BcxtfnYcyp9Zb7SkPbs3
	 U1fF05jRip6oOqm50Q9tSpgZTs+hTYfZhJwUQgzqai+mpnpGXVWNcQBP1v9srmduIXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hc3Vk4H+;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00422606A336
	for <linux-remoteproc@vger.kernel.org>; Thu, 24 Dec 2026 20:31:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00422606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hc3Vk4H+
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1bc747a59so2643975a12.3
        for <linux-remoteproc@vger.kernel.org>; Thu, 24 Dec 2026 12:31:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798144315; x=1798749115; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NjZFLDrEyQR6bhePtETK2xkZM+GS4kGtZnybPp9fkwo=;
        b=hc3Vk4H+2+lN8GtFlH3WQ2rxZVRsbOJhJCz6wcSkK3wriV/pnI7O8+AummNPyxa9Be
         rPhdenRmzGm70Q2sdodk7Ajn5utKdwaWDQ3wfxmzocLSLHfuy8swZUOhANdjxv+J5hMj
         hpvqBrg4CdMpdH21a7hZDLltAsPRJeWMGxLyCxizFc4oIiTzg2iXpVUXWfcAa/akgt6X
         vNxdBLF2/QQLXkLgfaKk15C7m/FhiydSqUdy7JN/AIJ2BxqDbT93/tnHhkFmR38KKjTp
         UfNkooBsAfZipS/6r2VjYoTg3efTJ1P5bIiyOkhPK9vLgMVR8TxYdKIyrYLCMAWLEwf9
         U5KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798144315; x=1798749115;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NjZFLDrEyQR6bhePtETK2xkZM+GS4kGtZnybPp9fkwo=;
        b=OX0WFchrkT29m0+eeWf3H0kORrPPJVckBs/b9TXX2hBAaQSOsobV+SRRlbz581ICBQ
         O0sDEkait09iJhuE51BxDwYvf6wzTEVc9CKsFkYVn5ouN2W3cSBMushZjsalapJOP3fZ
         KZZGd0D6mOsX6eSzBeD1iWefVP21Mx2O5lWejqvSl0g+RMMBVkohJprdnHqzpVpMz7uK
         9BCjODK1Wh+8S0DuxdifBZm0RNOBONa401AnVm7BcPQx4kgSakhh75DSfpjF+Pa4ZNm2
         hx2Yrt53GilBnOZyYgD3Dpvfxo2cxPU+SGTv5MfHEHX6+6QzqueiGNVyRprd0lT9ignY
         soaA==
X-Forwarded-Encrypted: i=1; AL+hErGQxzBNAolQkcUIHjL1v4NisGgNJ/kbEBjv5YtVjtWE5G5coLc6+LS9VRG70pH6jwG3XWwUGkPZyj80Pnb9/+hY@vger.kernel.org
X-Gm-Message-State: AB4q+uFT6uYrMoqiTM3HMbiBQSpmLUemanJbTX3rCF811yz3Gd1tUlJ7
	c6ODS+iVO+1xk5z4I6kfWnNm8j5Fts1AKICS4UgJr9vl2VbTu17CygPQ
X-Gm-Gg: AZFdTZeKO+PnJ8BuvpswqdYEQYfKdrCVMTKndHUekgoEWMIJJIVjy1cRnuw9ccBOjmY
	Tj19sny6RPvq6pYsMsrFNAROTIAZp/qvYJOL8uxyq4TZhIvq1vabAwBOR8ODELF5qGETethQjPP
	GeGxaW6pyeaOpWuUzj29Rbk25hf+DTij0CbIWZDnq78F1eLHW2k9/EnpOEdCbX/NbGM0NSZ1wwN
	RjISd5nnoWW12HT/iesJEEenelgtguBnWeOMLVge0hjoVlJmqMPFz5HXxLiSR7xg3cK7NftwNfs
	XpBDd9tLkGXK7A7qQSDjNyv85VKuAdUde/Gzr8S8JTlA4oLllsqg/zkJ3/p4Kcz2fJfck/FDQJ5
	sNRS3ql2jI616WTPtahl7AV28ahZcvhKyW1P3Lh6hNJ6buIM2anKIFY6J0Qf9BgytpTnTDDn1aX
	CRfLp52kc9/GJlfSbLEn/cvrzW31sGZEXuIhgxKMb60lRcf3MSQc9LOYGDwZBuPIfN04evcM6X7
	MciCzJ3mq2/HodXDvlmXX57MuXspxJcAe+Ho2tZR3rxOnCUa00k9o4ns4hnX2yeUxh+yFGohYVW
	l4V/yEgCGHM5tOg2iJVntnN5qSr5FD6HSRP3wyc7dK+QY+vbj4A0ogIdN5TDR/iR4zo+uwASNL/
	sMUTcHdBBlVctzdW0JNBZ0ewEJh3ym+H0Gyrczocz
X-Received: by 2002:a17:90a:d00d:b0:3bb:96bb:d149 with SMTP id 98e67ed59e1d1-3bbbb7c653dmr8797196a91.37.1798144315312;
        Thu, 24 Dec 2026 12:31:55 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm13457009a91.13.2026.12.24.12.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:31:54 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Thu, 24 Dec 2026 12:31:43 -0800
Subject: [PATCH 3/3] remoteproc: qcom_q6v5_pas: decouple has_iommu and
 use_tzmem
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
Message-Id: <20261224-mica-adsp-v1-3-798e8b7f7390@gmail.com>
References: <20261224-mica-adsp-v1-0-798e8b7f7390@gmail.com>
In-Reply-To: <20261224-mica-adsp-v1-0-798e8b7f7390@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-remoteproc@vger.kernel.org, 
 Chia-I Wu <olvaffe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1888; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=Z3Ai9yLDhJmIcfoqp8cN516QdzJUUxSDLX3Glpz9gLA=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNm6jabRDVWKWXxP0iL2VFjPTpnhMcEoU/9OiKhgZsqpr
 6lmM706SlkYxLgYZMUUWXYqff4amFF4+Y5w4zqYOaxMIEMYuDgFYCKxXxkZNiask9JKzNt/+cq3
 PYI/ZE3/cKp88VUQ3T3Dc3/My29OkowMtzm+MYvu8Nd6k7vYd6604Zx2EZZLx7WMDBNFeM3r2hW
 5AA==
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831

rproc->has_iommu forces IOMMU_DOMAIN_UNMANAGED. When there is iommu but
the domain type is IOMMU_DOMAIN_IDENTITY, we want to keep use_tzmem but
clear rproc->has_iommu.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index ff2483529d739..eda35ee2ed6dd 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -914,6 +914,7 @@ static int qcom_pas_probe(struct platform_device *pdev)
 	struct device_node *node;
 	const char *fw_name, *dtb_fw_name = NULL;
 	const struct rproc_ops *ops = &qcom_pas_ops;
+	bool use_tzmem;
 	int ret;
 
 	desc = of_device_get_match_data(&pdev->dev);
@@ -948,6 +949,18 @@ static int qcom_pas_probe(struct platform_device *pdev)
 	}
 
 	rproc->has_iommu = of_property_present(pdev->dev.of_node, "iommus");
+	use_tzmem = desc->needs_tzmem;
+
+	if (rproc->has_iommu) {
+		const struct iommu_domain *domain =
+			iommu_get_domain_for_dev(&pdev->dev);
+
+		if (domain && domain->type == IOMMU_DOMAIN_IDENTITY)
+			rproc->has_iommu = false;
+
+		use_tzmem = true;
+	}
+
 	rproc->auto_boot = desc->auto_boot;
 	rproc_coredump_set_elf_info(rproc, ELFCLASS32, EM_NONE);
 
@@ -1022,9 +1035,9 @@ static int qcom_pas_probe(struct platform_device *pdev)
 
 	qcom_add_ssr_subdev(rproc, &pas->ssr_subdev, desc->ssr_name);
 
-	pas->pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
+	pas->pas_ctx->use_tzmem = use_tzmem;
 	if (pas->dtb_pas_id)
-		pas->dtb_pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
+		pas->dtb_pas_ctx->use_tzmem = use_tzmem;
 
 	if (desc->early_boot)
 		pas->rproc->state = RPROC_DETACHED;

-- 
2.98.0.rc2.307.g244b56dba8-goog

