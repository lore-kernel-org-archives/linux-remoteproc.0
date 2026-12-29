Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507926;
	b=IqRYa6VhliubqG5CT/Gp9oAGCTj7bNp8uv5MxmqZj1W3VLd/PkS3fr6UpbhHJOt/F1X2
	 pEkFoz76WONEiIDQu08fta2jUlRb0qZLWw4iCmeG/gpCa6qgCe8AS/5w5Gqb6QeQR3nFO
	 QUhWqOJ+S6JPFePkt6kvc4m/8Nui3WBUWGD8Qf87NXM2CUWBrQJrHJCO5zVGQJyFRnyt1
	 LTSQtcq3Cy6+YPFIpxFRmkn6R1NRj08hJm7daa3v3PGJYtToj1hPFvsetJ8vQuCnE3rLt
	 5cBft0IjwERZdkaKcKEN84Ta62ujekcgKK40cRLv3AXLWWVOv/EMXqAenw/ykv8aLTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=kkLV1iVtx66/Xf4V8YMzgwRtt0w3C/NVnYXrj/hDwFw=;
	b=DwWDNIg4VLn23At4cJ5UJbeeJd8gzvtOJ172Dp5VWG31x53LhPnC/+TjnqiWDIkwEaIn
	 Y/rwH/g2in53cQJ61ndKW/WvSNCmp+hzeokg8cq6XAE/UAaONyyk0aRHrZvwn74s0Uwyg
	 Ils493z1GpawafQhv2jslRqsJJ7pbNONqLeWkWULnhpPNKQSIrwfxzq5KaLw5ixi7ZcV1
	 B4SeTw59NC8DvZTcIF5V4xf8ueu+KFiVSrZex4k05ac5xi2SjcJhTIwpojvmxAEkqgYqN
	 wfdbDUvPgRU/aTh6bGf+HtDAtXVWnPovoNjPkOreK5dHuD4E6UOZfBBLw19ioAh5ogQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dmZVHPk4;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47ED0606A682
	for <linux-remoteproc@vger.kernel.org>; Tue, 29 Dec 2026 01:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47ED0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dmZVHPk4
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so3537849a91.3
        for <linux-remoteproc@vger.kernel.org>; Mon, 28 Dec 2026 17:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798507924; x=1799112724; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kkLV1iVtx66/Xf4V8YMzgwRtt0w3C/NVnYXrj/hDwFw=;
        b=dmZVHPk4gw9Grnp8uXURR6NB+/oqw2BOzsVcw2S4nUiFe5ZOUxJOQKBaszGx0EarwF
         wSACZcnkr02LUrIdi9r3VxzFdXfOEB2Vz+qMi9fNjjiPhK4oBSYaAkMd3Fzw9mFGkcTY
         a2ySYzI1C5FwqLw6WElodg3gnn9uvKctnYVb/Be2wCJuI1SbWQ9+2sIJ6vI1SOXh3p6Z
         RUbUs+3W8QgURYYeRyHvSn791AAfxjEgmeqnwRmHCuQsG3XiuqMus032om/7L9GAlhDm
         9p6f7jbTp2RcRlaKPmGpbaUmixVva0w6ZQc7yV6WOoCwhSlpodmqBsLtz4OSZ5yJFyxq
         FCpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798507924; x=1799112724;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kkLV1iVtx66/Xf4V8YMzgwRtt0w3C/NVnYXrj/hDwFw=;
        b=QVqtm2GW7hAGbQ/QoEQ0UIpvIYB4rlKnLsr+XvdIL6vjZdJlFqtmaTWE6lL7Bu3ELT
         m1KzEEl6H3tMtyekhycghu5m0/4en9ZJAoSqPUS05sKM689phsIMAVF7T6UOG6LJD4c6
         NPBhQ1QvdSdbAqon7xF2XOYY1vGXxPOhc1B70OoQQQNh+OKaJ5HNSDO06wEPEhsgQ3K8
         byu8CTyy7oVwNNJvH5duqR7k+I2IuwaAT/BIGQxSOO2zOXHEVjkRcOwNNK4isxYlXNPq
         Aflm7Y/cNg6ICLo/zsVCP9KXj7U37LygTniVmU9YqgxK0zOS1yVx+BYubLF7JTYHlrVy
         Nqew==
X-Forwarded-Encrypted: i=1; AL+hErFk5vBxPrH110HMJ4GPcVbSpdwnIeFoFZWxWZXqmJNB6WojevGWptFfaUthwYzOQYIl2UxnLzmV3uGb9ZSnlvtt@vger.kernel.org
X-Gm-Message-State: AB4q+uG4bjJbbx1zTrrOI2zrlsgmf2exSsJ5Cs+8U5ETpIq64QVWqgYG
	IFNOMqan6y6YIGPi1E2LhS7b4Ck19odyY14eThTRy1igJzSeBJFW4beE
X-Gm-Gg: AZFdTZdRBiH70133UtGIU2NpDEi2qfWnHOJx2qqKHE/iv4QjMHQBGIy3Q6jD+Ohjp23
	g1RtKikox1j2uUgg+p5TTpPOw5/99MTYeN9j/tNTPfoQUl1JxxBsdZUbTwptX8vscAp0ygMoz4I
	cN1FzIzYc2XDKeMvT9BqN5WyhHrYjb4lbMoASYhODxwX2u5H9QYkN+W4nKpfsnavhDMxbZo2lRn
	aepKpuodQRLsK0YdIl4qJVLUqI8kmOj7OMei7I/chwJIIrqf2n4FZptE/20CANqjKikaJhyjFRd
	axe7T/AoevCNTXKq5Fsx71zTPgzYiF9Pw8Y0OXwDt3hPQAVVvWVpa6mxpW5ARqTU4FMik6Dow3F
	oqrWX4GVdPzRGXIx+gp8aRVaEnGITiDXttnrhp9++BfdThfyuP3gRZcQBe2ViB6XcJyrFaoTr1v
	6IlaUhiWLzBJfhc/staqWWNjADJDVE+M66vJv5AZUB2/4vGVU+E5PW7UrzdOR7tEEj5mrPzNE/R
	M11nqEOcmUZovJsVLfGI3Li/WO1SWJsFQ1S+O5YVWDNAFdH3oV41/PoNgz/HUWAqdQXIi+VWNwI
	BGoOs54Bcabf6mgbbaSA0DlczJzL/UOUQVsJtLwy9Nv1fjtJvOdoYlXs6iJrhnAPcVtNq6vox6R
	D2B+MO9Umi4N1frDMxG+iBa4wKqB9az1ACLRl9roV
X-Received: by 2002:a17:90b:5109:b0:3b3:c04e:4b61 with SMTP id 98e67ed59e1d1-3bbbb7c5becmr17001731a91.47.1798507924351;
        Mon, 28 Dec 2026 17:32:04 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm45264810a91.5.2026.12.28.17.32.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:32:03 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 28 Dec 2026 17:31:40 -0800
Subject: [PATCH v2 2/5] iommu/arm-smmu-qcom: use identity mapping for X1E
 Q6V5 in EL2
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
Message-Id: <20261228-mica-adsp-v2-2-4605bb83dce9@gmail.com>
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
In-Reply-To: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
To: Sumit Garg <sumit.garg@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Srinivas Kandagatla <srini@kernel.org>, 
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, dri-devel@lists.freedesktop.org, 
 linux-remoteproc@vger.kernel.org, Chia-I Wu <olvaffe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1653; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=mXynNJqGm0W9qK85W7tcnMGxF6M2TTUMRGYrKSCAutI=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNnGvH2npjcqlGlaZLUd/OttsjL+5s9zx8OfMf2Jl5dnX
 Mcb/HVyRykLgxgXg6yYIstOpc9fAzMKL98RblwHM4eVCWQIAxenAEzEx4uRYXfDYq6jU0+ukVxl
 Ou2I9qol/c3yBt55Wc1yXTGZyyf4rGdkeDLZ5vn1dRsX7pZYG37Kf/uvU6G2B0Ik5hd+dxHc8G1
 eOjsA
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

