Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144315;
	b=a8+AUT9ZysnKAukGqgtHBk24DdXh/INNfLiFRSus0B09RGK6/bcZ/ENpR8tebj4x2Tlk
	 3lQGv4KGlA65V3vtnGpx1SUuAaPGzsWhGgEKORGKDFn1cl6kYAZTiTvlxybpUGjMRRSmC
	 SguHRU9TOm1Yoz/WEHG5Q8BV286mSLd//S37Eigaxou67WyFYrbWsHvxyLDggsfn/ykO5
	 moc3iK2qNsmmlfdlBHkyNgAr+CJY600ODp+t5f7UQTmuwLrwBoFQa4L/C1mAg0NkPAvRm
	 j3Huhlwjrl/M3Iy5KsRkGTKPBjVFBafCMVcRaB+eRyQoF6kQ/v3982Cq18Ju/jHMyCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=kkLV1iVtx66/Xf4V8YMzgwRtt0w3C/NVnYXrj/hDwFw=;
	b=TW5IWILF17rI1DTTr6h+iYCRzadE5OTpO/kMXjySP8AGQYcSXtrfK8x66H9CbPZ6KUJs
	 hxR5qW/J5bA4ZaKyW19l8Cxc/SYXU+SsCpxTo51cYX2NCZcfp3quivkJY2Lzg+YfQ4ecX
	 gne2D9StJYncKmTIadApNfXeLRaAX254kg1UZB9IG904ZI+MGwD9QcJ9vmdiHoYfpwWNO
	 Zti3LeXa3HgCIHliASzPspzX9dEOjVoLxj5p6Ehl79+gAPRYDtjo129YxUzF71ED+SNap
	 XJuT11QOkjaarmPfQ5ZKZ6wFKiTXMA0vMSVc/eQHMLasetnSxUEmeSJU6fcMFWQom5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOZaNr8O;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B62606A327
	for <linux-remoteproc@vger.kernel.org>; Thu, 24 Dec 2026 20:31:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0B62606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOZaNr8O
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1b324c772so1877823a12.2
        for <linux-remoteproc@vger.kernel.org>; Thu, 24 Dec 2026 12:31:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798144314; x=1798749114; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kkLV1iVtx66/Xf4V8YMzgwRtt0w3C/NVnYXrj/hDwFw=;
        b=pOZaNr8OUvJSexxKGWMVp91lJALr4MPSyWA07wmyGDOo1BXxwG0X0WUpv4mpcN/JZA
         c9KuWRNuMWl8ZWoI1zF1y0lJf195Yye4uVjPXS4Vs18XyY+c1Lhl2fPfPk3ox4SHKwiN
         WXdt1xRqP3r5X+Gr3bVR9tADpF7RhvWnt+JF8/0YbTf3hqvi4Y6TzMi1iikBAKGeG01K
         BzmsbeBjZXh9QXz2hjC5zYADB//DIUYzofjhd+5AYm3tU2+7CKyCGePnp5x/wtdbDYx2
         PNS+U2omb3KLVqMGH5H7fL2mvOEBuTUjW4PrSh2hgaiWNYeTmBJZPu27D6lN3h7exu/C
         ClTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798144314; x=1798749114;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kkLV1iVtx66/Xf4V8YMzgwRtt0w3C/NVnYXrj/hDwFw=;
        b=QXV/bGZRfCF+qa0RJGd7oq7ATn0QIufHE7dNJKboa9BVD3FVxflsjA8QgAM6GAiNJk
         rTnMVwqpxYfxC7bPhOOl9KrWyaGiCiyMJFDbWzUhvEYuvMq/aGLnxu8REC2IYgjWKbbI
         DE8wLwz7U/V9ajYsJr/k4z9NMDWtlbIdHm4/wD5bmLmJmih8fqA7luxZlRnnUMiG+Pi0
         DR7iQ0seVYQKJwUADoRjQKL/mpznEO7584nDFCfFma2uEwCo0n+aMRhyl9IsQlaYTlC0
         I5Vh/vHLK+d1EghjUH6JHZmcu7XAUHXZTOMRcXgGkeGpHjhQKVyF3qqMcso4Hhu/4+Qj
         Sveg==
X-Forwarded-Encrypted: i=1; AL+hErFQrIIJYlPUk0cY13Dvc1/5f8vjX38LY2Pp9bdODKJGyspWBVWoamEDyi4PFiSkTWkEazUF20J+7xnmNKjbI/ci@vger.kernel.org
X-Gm-Message-State: AB4q+uHr7Qb1KECkE87W7RLoWrm1mmRyxDaCBqcrl8JHRgpxTwF/VgqY
	l4E/Rebh1zatHh6kivX6AVEyWE/9geHifw3hW+Z3fVQZDlXbctdCWZoeGYsZ3ACK
X-Gm-Gg: AZFdTZeNvdniJBuFiIDvCWo71jSoaZo/z5SjwN9gT0D+8sYYO2OMF6okfdkQ/9DKcDK
	UlRjSfhM77NDdGCtPy4E73u4M2xREN8qRxI1qrDT0KrpS0WYFu590uBMnP0lKcLPlhFsNb92SlF
	LQWFeY6Y95bTXUL2YqH0vYxYbA5tLVZHtgCeMtMuCERezL17gOZ6H6RP2ZJOtyIwqtO3vQYbIko
	t8+6r/xQ3SixhR7DkOsxmSiVVtK5AcTibn/yY1V1YM+Q8/5wEqmpkaBMepjmWqWxfjoJvNMNFpe
	UgZcXiCemGZdRF5tjQ6LHn08aCSc13FUjwiqXdprkGoQWmCWhJozLMennTDXSMnW/+QI/wIohy0
	UsVRDSCc/wqm7n4MJsjpExvWUQx7El06PBeId/cht2h2XP4bShfrKeUPbQOLrPEGaZVLP1Z9COt
	paY8/7RBhozjFte84k3xiv1eBqwlaUnlNMR2S1DmU/HQm645A/RdqgVc1bHMi2ufVLG2tIewHvU
	oqDsJ/DP8JK7rvAV/CAaAqO1QNYI+l6/WniTJoExYLv76tqsWf5A+6ij+eeB4ln9vcbPCxKxmeW
	UqAvz/aeJVMvENT+mR4AwjPU65mJpA1JFa9pnV+MI2E1JVCDuX2P3ep0yIL0Gc2oYHWCrMtXSsi
	MWpKGK7mFxrglyD8XRHSE97k1wuyoVEnUbNTO6C/dLf2/fy3/QE27BnyxMlFZ8Q==
X-Received: by 2002:a05:6a21:8a8b:b0:3e2:13e9:fbdf with SMTP id adf61e73a8af0-430dd613ea1mr9173555637.35.1798144314315;
        Thu, 24 Dec 2026 12:31:54 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34aec5sm14079132a12.22.2026.12.24.12.31.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:31:53 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Thu, 24 Dec 2026 12:31:42 -0800
Subject: [PATCH 2/3] iommu/arm-smmu-qcom: use identity mapping for X1E Q6V5
 in EL2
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
Message-Id: <20261224-mica-adsp-v1-2-798e8b7f7390@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1653; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=mXynNJqGm0W9qK85W7tcnMGxF6M2TTUMRGYrKSCAutI=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNm6jaaNqxvTvlVJNzeJ1Ngxtk9JnHVnwhU/qb4nKy5rt
 tq5T5zSUcrCIMbFICumyLJT6fPXwIzCy3eEG9fBzGFlAhnCwMUpABMJfcXwmy1x/3PXlYEpD1ad
 nL8+dX7ZvWsnls3jXRUqujBOvtzs/nRGhq5ZD6Wm/TDNVvp84OaanR4ZE1i0Zj7LNXv679Viicy
 H7KwA
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831

When in EL2 but SCM lacks QCOM_SCM_PIL_PAS_GET_RSCTABLE, we have no
choice but to fall back to IOMMU_DOMAIN_IDENTITY.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 583bd58fc7b5c..3a743ce3d89ce 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -436,6 +436,12 @@ static const struct of_device_id qcom_smmu_client_of_match[] __maybe_unused = {
 	{ }
 };
 
+static const struct of_device_id qcom_smmu_pas_client_of_match[] __maybe_unused = {
+	{ .compatible = "qcom,x1e80100-adsp-pas" },
+	{ .compatible = "qcom,x1e80100-cdsp-pas" },
+	{ }
+};
+
 static const char * const qcom_smmu_500_tlbival_errata[] = {
 	"qcom,eliza-smmu-500",
 	"qcom,glymur-smmu-500",
@@ -617,10 +623,14 @@ static void qcom_smmu_write_s2cr(struct arm_smmu_device *smmu, int idx)
 
 static int qcom_smmu_def_domain_type(struct device *dev)
 {
-	const struct of_device_id *match =
-		of_match_device(qcom_smmu_client_of_match, dev);
+	if (of_match_device(qcom_smmu_client_of_match, dev))
+		return IOMMU_DOMAIN_IDENTITY;
+
+	if (of_match_device(qcom_smmu_pas_client_of_match, dev) &&
+	    !qcom_scm_is_pas_get_rsc_table_available())
+		return IOMMU_DOMAIN_IDENTITY;
 
-	return match ? IOMMU_DOMAIN_IDENTITY : 0;
+	return 0;
 }
 
 static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)

-- 
2.98.0.rc2.307.g244b56dba8-goog

