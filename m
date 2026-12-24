Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144315;
	b=bA/nPljWn9rbG8gAs7P+Sbfb6+ZyxsCHGQXcBpMZGv3GT3nccBRkKV9zogeiydmn0MYd
	 jGSsoS5ax98+R8hVvaZuH9q1GlcUzaN3vzcQ7NrgTgFIrfq6ENnCLRnwNqFMj/6oFyLih
	 wnhqheqBPUEwEHZoGmSAREzHAAKR/eK1D9p4IqaDRGRic5BAGNzO1vCkd8BPxvHMGao6O
	 Hr26Ji6P9v01gxNgFVjgREB+x4Amurt+FBJvV5lbJzHZrDGiQpY3tZaEH5xDrBDbcIC5V
	 AegEQYnUsfgXHRZBZoeQmC5WknVD21MrwKElUdh3WtYLeVhqhZZbCF0LWQHjAnal6yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ptY1n5lii72N0978cNBJQHxXClSSTBfkS+m/uB6NW+4=;
	b=N8TL0CQYzJu8pHnWdoWhD0VV5NLmAYWSDYLvgXv2dL15aIWhxBKsC2NbFWeSVxfWfKij
	 cAI+x+LYN6670s7Ls0LiyLPmYLmlSHAmTuqo1aQMrassxnmcM3oLWtKTx+/vAPFGsmTCG
	 Qe4ECR3QM+VhM/FM+QDaj3qTUG7dE8+fN4v50PvRmQIoPP/+xd4Mzvf16qiVUkywlFirt
	 0nsZLZVG4nOuBK9EcjBv97D6zwLpjtOUnR2sE6tcvjZRwxiCG2C43GEnKCTYKruqTj9oK
	 +rSBJk/E1puPJ30vOyee4XD+mGUcrxUVZSNWuMjwTMJlV/T+Xn4ZPu2/ZtAtGMpJvzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mLTvyEBq;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB20606A32A
	for <linux-remoteproc@vger.kernel.org>; Thu, 24 Dec 2026 20:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AB20606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mLTvyEBq
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f776e574d7so25055295ad.2
        for <linux-remoteproc@vger.kernel.org>; Thu, 24 Dec 2026 12:31:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798144313; x=1798749113; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ptY1n5lii72N0978cNBJQHxXClSSTBfkS+m/uB6NW+4=;
        b=mLTvyEBqMhFxBwG/F4uLtlfO1rWDDM2jOvs4apsmjemM6Ha0/e0M4JZkHP6nz6rilL
         nwz4DFeWcfX6Zq+4S8HgnbvMd9rolproPeFNJa143f8vNODjsAtRx58H05Idd+3zjEWg
         uZ7hbAnlN038NK+SEKIWI+ur9jGEPNreIphLbgWfW9WPXJPEMAdrSdQTjMPS+u/lFcwb
         5vv9/M/mq8u9B6moRcB81IlUG6e0i7Tjv/thZrHWPI3y9SIfOIuNb2oW/sepZA2+soVh
         9jKn8F3ev3TX3rmgP5fzGgRosvQmzhgyVjezCF30okYcfn8ailGGjLVm0vg4PrWcOxzj
         0Whg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798144313; x=1798749113;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ptY1n5lii72N0978cNBJQHxXClSSTBfkS+m/uB6NW+4=;
        b=bQB1yX1insV/Ai7/g0lZ1gJnw+NWKNOeDVS6LRbnKMTCvoua8+TyII0ExAzMUgp4l4
         zKji0mzblO12UXfbQgEerxxX+wNM5LXv+bbta7P8yHOmOzwLPLGBHJczlFruQUVPMDqY
         mZP+lv11roZZSg9jNw7Id5W54MlPN0fLMd2DsZu1usCLiC5BpKpPzL83QLP/1Moq1EwR
         0RXhv2HZD91dmqVxQqyiLyn1JuGC6ykvVk36ivIv2W2iSu3vA7zVikbi6z+Y191hLaYf
         tHk9Dw803EKLI24DQyrVQir7EVPIgHazaKEqrnFU3k5qRYjQbAhBsYFi0ZhVz2qDHv74
         KV9g==
X-Forwarded-Encrypted: i=1; AL+hErFn0TvEPVc6bGu3mXvic0UC4DC++kg6eqKW5+eEWJl/KKZa2n2pt17r4puMYX925Srkea4Iu8MmEK68kYxURoQP@vger.kernel.org
X-Gm-Message-State: AB4q+uFqLQ41hEK7OiEho9qC7iGmaTuyHbVIME49sH3vH/dZEjvjXccR
	jIlr21aOC7wE0oV17EBh74Pz8NcVQEUJI9umf/olGbSVtQCIv/pSuZAl
X-Gm-Gg: AZFdTZcc6J996e2GUl+XKtIQi8YhbGwpiv01kFqlpbm4ESIoLUMIiV36lZnqKcPo1yF
	0LwXDqz/DMjMbIVLoRYp8Ns418pJplwnUffzlAIb2WIE7gMkjlna0/NQ9WL5d4AW/ZSuCE8ram1
	EO4qLMBSvxgFpTIA7KKsdgw95Npq0k9DO1TtfQIfvVc5v3fK73YkUuhEs3VK4uvlaT+rrU+lctv
	XAwrlZxbOY70Es6BP+Y+4I9lWsG+vaQFY1ncGXhduQcWcyybli5rTYIno/arYxuJJyi5s9aNL7m
	thT7yAEWapTX5NfBsiKuxBmW/Ho1OUqt/ivA05RmIRMMRDVQkRgxmn8R/wIKwprMJGb1INPNLNL
	9aWERH0VemOlr2UKAIozgxFGySQ7sS+DKDWbyT00FzFNxmgPFgBjawVWPnjZo73Wnnfw+aWREt5
	oDlRDOaFfU0BxxG4UsO+3QVhoVupGQVqruF1AnQwenMLfjGK2iwenzPKzi6/TdhuM5eDPKDFRgP
	AVs7lVVCUGUXSP+pQrnteelJsE/Wh5Haq8hDS+l73rUkN5nhlkKzV+hA/J3GIuAra+rOr6exPrm
	1xasZooplVCtrTkLpo6NSoZSIJ6me8LcP0ozgtXANNcnAJ+urWA5ISvM3Fw0adUGNQn0uGtM882
	FeTGg4E5kwQ7rOer7I+2+tqXyzIfZACdb5HOe64uQ
X-Received: by 2002:a17:902:db0a:b0:2ef:f656:2dc2 with SMTP id d9443c01a7336-2f7721278c0mr98012425ad.31.1798144313331;
        Thu, 24 Dec 2026 12:31:53 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f712e37061sm105409275ad.16.2026.12.24.12.31.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:31:53 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Thu, 24 Dec 2026 12:31:41 -0800
Subject: [PATCH 1/3] firmware: qcom: scm: add
 qcom_scm_is_pas_get_rsc_table_available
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
Message-Id: <20261224-mica-adsp-v1-1-798e8b7f7390@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1774; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=/BVYqtQLKIPQumewPFFq6fb5WcXgzOIqilnzMmsTQjk=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNm6jSZSbpf5Nikvm8awSCHkVe0n7vt85gkPw343H75ud
 7n5zumAjlIWBjEuBlkxRZadSp+/BmYUXr4j3LgOZg4rE8gQBi5OAZjItf8Mf8VvFtj4nLwjcCRx
 RsC2Q8V3Xny3ZfhW5h0dKp4Qm8hyfS3DP12fM5xJvkr72CdtY2wUFJvzzEnn5lWXxsgnd833GE2
 azQgA
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831

When QCOM_SCM_PIL_PAS_GET_RSCTABLE is not available, we might need to
fall back to IOMMU_DOMAIN_IDENTITY for iommu.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/firmware/qcom/qcom_scm.c       | 13 +++++++++++++
 include/linux/firmware/qcom/qcom_scm.h |  1 +
 2 files changed, 14 insertions(+)

diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index ee2d801892b0c..1da2bc5544243 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -1038,6 +1038,19 @@ static bool qcom_scm_is_pas_available(void)
 	return true;
 }
 
+/**
+ * qcom_scm_is_pas_get_rsc_table_available() - Check if PAS resource table
+ *					       retrieval is available via SCM
+ *
+ * Return: true if QCOM_SCM_PIL_PAS_GET_RSCTABLE is available, otherwise false.
+ */
+bool qcom_scm_is_pas_get_rsc_table_available(void)
+{
+	return __qcom_scm_is_call_available(__scm->dev, QCOM_SCM_SVC_PIL,
+					    QCOM_SCM_PIL_PAS_GET_RSCTABLE);
+}
+EXPORT_SYMBOL_GPL(qcom_scm_is_pas_get_rsc_table_available);
+
 static int __qcom_scm_pas_mss_reset(struct device *dev, bool reset)
 {
 	struct qcom_scm_desc desc = {
diff --git a/include/linux/firmware/qcom/qcom_scm.h b/include/linux/firmware/qcom/qcom_scm.h
index 48e627079e978..e1d08a062729a 100644
--- a/include/linux/firmware/qcom/qcom_scm.h
+++ b/include/linux/firmware/qcom/qcom_scm.h
@@ -60,6 +60,7 @@ enum qcom_scm_ice_cipher {
 #define QCOM_SCM_PERM_RWX (QCOM_SCM_PERM_RW | QCOM_SCM_PERM_EXEC)
 
 bool qcom_scm_is_available(void);
+bool qcom_scm_is_pas_get_rsc_table_available(void);
 
 int qcom_scm_set_cold_boot_addr(void *entry);
 int qcom_scm_set_warm_boot_addr(void *entry);

-- 
2.98.0.rc2.307.g244b56dba8-goog

