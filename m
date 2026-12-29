Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507929;
	b=whz5tpiuJdFaKJqicgjrDTV7yr8abYfKYBPvdB/jnbmF/fbOMGy5Y7GWLzDTtkHLQEe7
	 +65BOeJs2ub6ZStcr23wz/XeyESDpdjHI4HpeRCz4LvsCw43oV+oVp4+d5b38s8q2l8IC
	 KTHqLqVwhB+gnUudakpgBH8xAfXXuPcDzRz+EnSn8IOXQF9leMjglAO8JwSmTRTl2SpfK
	 VS2kPlaIC7wUHcp4eYmRuANLTzgbT6NIqrSq/aObdNfzMNiyHrKIFs/Hx1bJqd1pix8AQ
	 7d4u6xYLFqufmx/kO8LHRnrQMxZqKvYgiRvXEP8VznE2QpCGnqsqVNOlGhNFLDJVz7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=/TkpaMnqN6/rLrv7ivJ6FneZRFunPIKauzq1PkGmZ0g=;
	b=VlyIVTseGL3GVBVkMNmHLJ8aX0h7wr+g/Q3AN6WAlcTgrsuATTMJP8EWSBpZomyxRHPj
	 2wgbPRgdwQKXBtu7yHsJs+iAyki2oPga7XNNjOJCHPQpGwIjx9oviTm5lNJ+iUfJaOqpW
	 b4M/wopPY3wp+67ZnocHUJAR8W3wbPsa4XZ44jlQP8veAjvbapgY++630yzgSEeDb+ljv
	 SfaiIK7uKAkOXQw01MowJD3cRRANX5jafWIFUS5OgkU6M8HInLp/esH9ahSS58Z8ATTNB
	 F+5L62tQn1xtCivmyQzbeAuJOtsf4dY3ZnA+X0a7gQVVoikYqtMybqRqmfEaRwdpAGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CAaZ31gf;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD48606A682
	for <linux-remoteproc@vger.kernel.org>; Tue, 29 Dec 2026 01:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBD48606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CAaZ31gf
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce48a9322f6so789705a12.1
        for <linux-remoteproc@vger.kernel.org>; Mon, 28 Dec 2026 17:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798507928; x=1799112728; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/TkpaMnqN6/rLrv7ivJ6FneZRFunPIKauzq1PkGmZ0g=;
        b=CAaZ31gfzriLOyJduqaFsOVmHqNKO6BxBhhb4JWGyudVFynuMb2NAU7OkfxGXmOTeJ
         RnyJU42jUjCtB2Eg0lzxRie+Zzm0a+kBLUxC+pv1ZeAatb5/fdGLQ0FV+Li6P5we2j71
         gBIRqJu/olUksmNvGvDaXmGIg2QMvGxFd2BAFIkmCZ1Y9RIRsyJvKg2MVkBOhNMC8qBb
         bFHMuViKQk8K5w1ldGLc9I36oy+MO4M9mz+w0Ob7ip6Mk2laiPJnoRNQJyb9yr5JukIB
         Ewfk5H5X8Rck8wFp0Kz2vicEfFtmp/UDfnt0fotxPyE7MSiWWSzizxi/IGA3Q624JvpN
         nG9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798507928; x=1799112728;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/TkpaMnqN6/rLrv7ivJ6FneZRFunPIKauzq1PkGmZ0g=;
        b=l0A/w0PsFT1a/7Rfh6HUGIDKDjAaC2gBuWqkMDOuOvpxGjqFCTLy9fk2PNu+WRG5qu
         MI0lfB+Av5roDrB84NwoQ1ztUhAoEk6pC34oSo6+uYxj8+90LXX2G2Aqn0lHfah2zL21
         oOt7FNPc0Ofc2hrRAGBsyiFfKyV8zkbnDAgpTJOv3SwNIPC96zbK5EC9SxqkoK58Z/87
         808nsDZmWxGsKquTnGIkqvHh54OUEsNpAzJs6jK67T98AU3WdCvf4tWDB5CXKvPtLBDy
         S2mpqTFCe7yF/7fk8ua3DbC+GcAz12rb2uL+8x7MbSb9WdNfxet3tVrXIKRgzKcaMMer
         lRGQ==
X-Forwarded-Encrypted: i=1; AL+hErE5Q33KoyKmFyPLEBxPaPGSO1oXBwVl8Ob39HL9a3Jjk+GcdwjxpAaoRsuucXhopLI4mLpgEjPuVPH8R/7i6uID@vger.kernel.org
X-Gm-Message-State: AB4q+uEHJHw6uwSAgiDy1STzq1BsK58D+v0QjDMZfi+JGJwfYmsPWgHk
	CrJHQ2TrVIAA5yIqudNcRDc3+DxyZc5JTO1KyO2+WeNPlO8/XDA1Y3Nb
X-Gm-Gg: AZFdTZf/E8qzkFAHYULcXywHYdR183IwNlyxPBvlYbqmdN2CxEibOpr/4Vr5T35IgVX
	Vbq+ll4H1z6TZC8rxRZ2KViNHiWdb+HMhGaseze3RtCJZUhUqi4jn0XmgLgl3h9tvGlMRbMIKXZ
	5hp71xKjs1zVtyRJMaTgAbFHzwrbmtuPoalcSJrbr5zch0lYEakvCYE0pWqX0nq2tGjPHg73adh
	ELsIrjS1Fib5/oiZP1hro1RbN3zXruR8a5U+zNLDQHQDrMXT0f9vyNTZVZLrvvwZnK45yWNKFOy
	bs2NIPDcV139oQlZ/FPdYaazHO9Vn3OC6QRMtWG2mRm67iqmqgLf8ervdrIebP0xE4uovPEkK6w
	eJPTFxAEMBkYDbkgCphN5P5hCDaZidJfvGYEKq7vXnejeCasDtrM7/ghDePyChJ7jtM+pvbl8VZ
	cHCdiKXs8JzrK6RDmCAsFljFy091kOpKDzALDhQptgkWjNcvLhlHo1KosWXVeJ+dhvC/pdysAv+
	QWAvV9pd1q/Fh+shJvSApAmsJo192dpV0w8AyjCnpM+YDE4MxT7U/oZ+7681J8wuF3BWn8O5VSg
	/2jwT+tk0m5VNCMOr3OGd1clQz9VaPqULhAlIgvL4B4raZNgPUkIa9EcddY+g3+Z+F/PajWZEqM
	v3gGgIdy1uSd0LwTmSAGikWZhTCT3DvExDGWVug3M
X-Received: by 2002:a17:90b:2dd0:b0:3bb:7ff4:1e17 with SMTP id 98e67ed59e1d1-3bbbb4c8c65mr17363794a91.38.1798507928053;
        Mon, 28 Dec 2026 17:32:08 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm43685263a91.15.2026.12.28.17.32.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:32:07 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 28 Dec 2026 17:31:43 -0800
Subject: [PATCH v2 5/5] remoteproc: qcom_q6v5_pas: get_rsc_table is
 optional with iommu passthrough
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
Message-Id: <20261228-mica-adsp-v2-5-4605bb83dce9@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1135; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=qAMM3umUTWSfeboUk81eSGO8Cxay6LlGHWcZAaTZaXQ=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNnGvP2COyym2bde2yYzb5pFMe+Nd7rrQp8d/22w01B8P
 7f5+pznHaUsDGJcDLJiiiw7lT5/DcwovHxHuHEdzBxWJpAhDFycAjARxVBGhnXWF1fa1+/nOfHG
 TGfi3dvhNbmJ/s9YpTNucr2arVXH/oWRYUPKTel1Gkl930TnfbRYMEOzmHP1ymrmPYlKmqZ6Lx5
 pcwMA
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831

When the iommu domain is IOMMU_DOMAIN_IDENTITY, q6v5 boots fine without
get_rsc_table. Clear rproc->has_iommu but keep use_tzmem.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index 50c454ba466f5..a54a5fe11afad 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -953,8 +953,15 @@ static int qcom_pas_probe(struct platform_device *pdev)
 
 	if (rproc->has_iommu) {
 		if (!qcom_pas_is_get_rsc_table_available()) {
-			dev_err(&pdev->dev, "PAS get_rsc_table required\n");
-			return -EOPNOTSUPP;
+			const struct iommu_domain *domain =
+				iommu_get_domain_for_dev(&pdev->dev);
+
+			if (!domain || domain->type != IOMMU_DOMAIN_IDENTITY) {
+				dev_err(&pdev->dev, "PAS get_rsc_table required without iommu passthrough\n");
+				return -EOPNOTSUPP;
+			}
+
+			rproc->has_iommu = false;
 		}
 
 		use_tzmem = true;

-- 
2.98.0.rc2.307.g244b56dba8-goog

