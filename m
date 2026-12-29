Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507927;
	b=PYMeJIFp1dg/5Axs6Hqcd8iosWWgKJWFYZDg2a2zS1W9hyx60NSXJVMEV2FPTFDtiFRL
	 0jYIcrMWVinfepzI76W1j8V3GayoFkfWIlk8nZeGxckM9ND09Jogvz0UEiilcAyaynae5
	 04dVv5eGtsytww4l5jrj63xK+b/+gL5Gm+t3hdt4LqMbYLATNWCbKdeoNTIaY6Kw+uy1u
	 QxxcxmrOgvy3B1TbyX+fXod38iPk5AEhzMqPTfHTT3Ohclz9O7aybVKg3OgNbcUknNXCp
	 q84KCQDNmFfnLb1MTrjaJSXrufxMkrmETnlRm5THh9E9GHGE4vjsmkp/lK8zWVArkDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=p0IQtVJJvTCicEWvxWH/aUV2yf8HpSbR0OmoODEkvE4=;
	b=P0vOAS0knl5ExqgMfkLsZAcoBZZd0hvH7cs8wSiWifEXVJwGtDQBSWMOjSDxnGwwm1rD
	 TC9u7DLS67h6K3JAFjO84VdQWUu2/jw4D4vro2CAvfj/DxI2IHncNEv9nAIUN6EF0XI6d
	 YNuaHPL1d0oR8S6d5f0JUSuLmR1fRyrhFvdWT7MTpQ7SIHaZBQCsU7kp3+MDVhwR+1q+Q
	 RfiFz8o3xy7AbQ7tzMdFqCh6XCbrFkS1xllSaEp6Iw/irhY7Pqy9FqOfKncHXdIAbZapp
	 2lAD9dRAFvbihjfUhD8pLnJLW9ZhxR7q0UO0M+zdkMZISXR80JH6aZq9/DBDjIcDDQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrg1ksEf;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE66E606A689
	for <linux-remoteproc@vger.kernel.org>; Tue, 29 Dec 2026 01:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE66E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrg1ksEf
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cc751eddf25so4144698a12.3
        for <linux-remoteproc@vger.kernel.org>; Mon, 28 Dec 2026 17:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798507926; x=1799112726; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0IQtVJJvTCicEWvxWH/aUV2yf8HpSbR0OmoODEkvE4=;
        b=qrg1ksEfdepXG34pVW43SZRyezs1CDR56daAslmHGtBGfwwXKUkFa5Vj4R9u6KF+ie
         VpEkMi7KJ/RP3FvuXJN4AvzS/CXZpf8y0q9uzIl/plONValu7ri1j5lZ3NDvhso50/3G
         VB4mZMgjjXOo/TUYA8Ipch3CQbMUR2l6SCltXC4lEwk1FLpKULT7AjuJYDYYXgkHIm84
         nwc+PeeA6n6bpDgrfqYQqG1m7OfNNTtLqXDwXgICHhqtYB5ARRxCkqUMdE0wicpMVqtc
         wqDY+wYkPzcL7xiwKYC1GWGKIHtJjAgvO185CkCQMs1e5hzMPJq7jzhil5vTqoSkEvYm
         Hnjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798507926; x=1799112726;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p0IQtVJJvTCicEWvxWH/aUV2yf8HpSbR0OmoODEkvE4=;
        b=WPJZZcBszWlxF6UAFJw0y9Z8rPOo5diE/d8+ZA58hVDJTUbZjcX7OsVjCuJhvbgw46
         mtfVqXjU0xHn/8E5TcoFKAGKajfX3kvWZtEwFa0riTRVGET2242oimPKjLCNGgjM6053
         1qCNGrbAdqN/yWkQMl9ln2hjwaNQ/2pgd9m3/d1Q0BLOTS8oq2EZOofXeRNjihUhrgIE
         gHqIczw9guZE+L0nBvCLKJSldxZGZjuAMFaW8YwbsSiC2f7Fr4m5+gf1YVwS1gFsKf/L
         OD1i4ekkHwoKC+5tDLP18uan0NMDj7Wwh02EiNnjA4hz8t8MuDDASQrFWsc2FFsjHMBs
         AxnA==
X-Forwarded-Encrypted: i=1; AL+hErGrA9ubxw6kvo2PMR3N2ldckn0QJFqX6diyv7/b7Z7Iua8Lh149VYGW7s/hiy3J1mtVn0QXUG2XhLmRiJm9tUM9@vger.kernel.org
X-Gm-Message-State: AB4q+uE0ORC77BOQeIALNmANx61V5uFBljKMcd9FPGzMGNBiOivF/OcX
	8IS6MAC9cQTfnwGRAj4DVppbEPFUVaXTRFhx2gk5yPhrmXCk+nhAL6xS
X-Gm-Gg: AZFdTZcMcYNuyevLMs70Teov8HZZ2cQoNfU8W3nQQW9vGGsZuipePu0+rUqJrxv8mW0
	d7i3W7Cz9BAGgqWCKf6wohGiIJcIjw9jL7L4boWDFpIkLRIsbDSno14znjFx+XdcLgQGte2otA8
	hZdyKO4MmWEqJAvhe058tJN7Nxd0Mdj4eqBMENdEKmZrxLBc8e6xlOFP9kywhUDI9d9YbC/3dRZ
	R+H3y4RYy469Xrl09A5mmD+raSdrVrUdvvHRT78Sej7JsSrGO64NyLIBumGQec1v4YwTffm5rGO
	+c5GKd+nFD49Kl+tshHKDFCU8pO3LW3IpXDcHfnJufNZdazBcvz9EIKFjvSCoKbQWREhW7LvY+l
	1dRXfNnWJWhl8xvuIUfRyPQ7XIWksyze3tzG8+ZRbne+IUOzrsGNIchtuSEtdXsll8KiIG5H3sV
	bT7KxPUoWZjXhPqCKIZ3/Ku8RHMTKtP1XLMFFGYvobWeHqA14kX8w1SPgecvFpypCyJ6zkt3M9N
	yQmTyd6CGuhOJ2yGdDJxkTRZKMlmMtV4JafwYmAqUbjosQ2h3E7xMhJREPClDxuhmLpHtz7XsjB
	DejEfukGZ59/eKxzv3obs/8CWaMo0vVhzcZTcrQlX2Kf9vlLgTQjo/Fn4kyD56eXM9wa+fty0jf
	6ICJ/F3PwFO1wjzn1LTVBqX4AjgOeINkQdcRgPTUg
X-Received: by 2002:a17:90a:a115:b0:3b9:b6a7:5e93 with SMTP id 98e67ed59e1d1-3bbbb8e34a0mr12578371a91.59.1798507926091;
        Mon, 28 Dec 2026 17:32:06 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm24930622a91.0.2026.12.28.17.32.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:32:05 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 28 Dec 2026 17:31:41 -0800
Subject: [PATCH v2 3/5] misc: fastrpc: skip remote heap with iommu
 passthrough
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
Message-Id: <20261228-mica-adsp-v2-3-4605bb83dce9@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1384; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=EwhX6AbSkwP8Gzx/R/qQG6xo7pFLTwgCd1u34xm3enU=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNnGvP2v8h7op3/7PrUi7PPTskklZo7vGPcFv6iJnlAQ0
 Lk2cWJORykLgxgXg6yYIstOpc9fAzMKL98RblwHM4eVCWQIAxenAEwkVpiRYdO2ZVZ9e5a6ZS+M
 YN/226B+s5yIOQ+nv8zC79wvuOv/xTAy/Llk1/G5iSEvKLQm7BLb6l86viL/Op+K+cvccTx2xkm
 dEwA=
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831

Commit 5bdab8e3f7651 ("misc: fastrpc: map ADSP remote heap into
remoteproc IOMMU domain") maps remote heap into remoteproc iommu domain.
When the domain is IOMMU_DOMAIN_IDENTITY, iommu_map is unnecessary and
fails with -EINVAL. Skip iommu_map/iommu_unmap instead.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/misc/fastrpc.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 283521a70ecfa..f2d450e03c7e6 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2694,6 +2694,11 @@ static int fastrpc_remote_heap_map(struct device *rdev,
 		return -ENODEV;
 	}
 
+	if (domain->type == IOMMU_DOMAIN_IDENTITY) {
+		put_device(&rproc_pdev->dev);
+		return 0;
+	}
+
 	ret = iommu_map(domain, addr, addr, size, IOMMU_READ | IOMMU_WRITE, GFP_KERNEL);
 	if (ret)
 		dev_err(rdev, "failed to map remote heap phys=0x%llx size=0x%llx err=%d\n",
@@ -2731,6 +2736,11 @@ static void fastrpc_remote_heap_unmap(struct rpmsg_device *rpdev,
 		return;
 	}
 
+	if (domain->type == IOMMU_DOMAIN_IDENTITY) {
+		put_device(&rproc_pdev->dev);
+		return;
+	}
+
 	unmapped = iommu_unmap(domain, addr, size);
 	if (unmapped != size)
 		dev_warn(&rpdev->dev, "partial/failed heap unmap: requested=0x%llx unmapped=0x%zx\n",

-- 
2.98.0.rc2.307.g244b56dba8-goog

