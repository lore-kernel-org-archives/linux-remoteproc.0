Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013017;
	b=VTxTbBfDOuc2Ci5KExJZXq36QkKnWUtSOAThFucAY9pcNMU1Bt6yXiEcmWnUsha/DhSe
	 XpYPpzJ3p0IfEEqdsMPMBU+7ysrYvSjS4Iz5oKnSnCt1teo+ckCkcxjIn1CIX5MTbOvzU
	 +1poZP0L13GzYANi9oXIuEVW/F18epuSTll1kjUWsH16LNnKjslBTmnSv7f7MWnj2Y9lD
	 HWcXIhbkTFIU3v3rMhW9DlcaNxxI0hsBPk30hAgN5DeU8ld9oqc8dwu7ww1jDpBSGOQQ5
	 SpmQg7vgbwd9KnAUrzWSMoTGP+kwkuA2qEIiqN3OlxeGR7xf7I0BZlPDiGCSGvomGdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+IlUkXQGYg/TEwRUSoJTC/zb8EuJ3l5bhLl6dZRJhg4=;
	b=zoe4cWMU7Y41uU2hOSd2S1jJxPWt7tO87Bbh9V+68xL0+jMNDzs/iCJk6Aqi93+oW14B
	 E5lu12qUq/Jk9/31MF0ifqDK3rlIyYsPm3WTzhu+crtIhGUGf+jQ0bhcYqWBbWxBFCtWT
	 p/DC4IB00Qca+9iU/u9MDWct0DK3INHpLR00qANd520kVjX7+PTvmmN+sYlInm8wjcCPH
	 nRfix6eUFVRG8AFO87TU/1k1mW7POT97OwSlQ/V+xR1Q5T2sjMOq1J6TAG0isPmICanbi
	 I6C/snuQPfGLk67mnHAHQGYetl+SxQSPMT9CU0bm/gPd6GJqGn1w28g05NJIFacmffQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eL7iYHrA;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EBD1606A33E
	for <linux-remoteproc@vger.kernel.org>; Wed, 23 Dec 2026 08:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EBD1606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eL7iYHrA
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bbdb234b1fso365020a91.3
        for <linux-remoteproc@vger.kernel.org>; Wed, 23 Dec 2026 00:03:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013016; x=1798617816; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+IlUkXQGYg/TEwRUSoJTC/zb8EuJ3l5bhLl6dZRJhg4=;
        b=eL7iYHrAosNZSN009tiW2FvOOkWixQx1YYtje38EZSKxzce/MmWZTQW55Ppp2Qei+0
         7zlSN459/aMYxlVWvpLB8pdASEn+P6pyckWBHz8mhH0yP266ikTZtwKr9U6I8uCnx8Q9
         icN2KqjrRY7hXX5Lqq/YwGfHso8IZQx5kRZGZoMzRcdoaAQ6Eps0EJ3tbgRteTV5lHev
         whfajm+81S3LlDPsZIwnYb7kiQ4XNswOkzbaaLdKcPLpUZk+gHhNp8/VgnKMz3wpNewV
         oSfhW5FytXMrHnVAdPKyhkNkaNaQcBMN8kbQIm9O2cXr32sWarG5wQu9ugnipx7GNqoI
         LA1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013016; x=1798617816;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+IlUkXQGYg/TEwRUSoJTC/zb8EuJ3l5bhLl6dZRJhg4=;
        b=jwgKUwriwc/DVs2Foan1hSLeCZjVYgMnLgAaZE+E3Af0xdEJdN3QZAT3+rVvEADTb5
         SbEHoF1zrctW9KcCJMZF6RWPFBzQUbObp/znDuUBt2mQc8EYk7y3KATVnBUUuvRswQdN
         fKGnL/c13IwVuOm3WhKS5dtLtdBaofMrrRsJR2djZMScjzRV+LtMDBENVkLi7nZMIdAr
         zUQmsYC1Ue308HatpKCApu6eYlUxeACQlJ2r6tHXcsQkH4YyvBGSFX+Jf00XW/qoVaCm
         ZQjlWBIdeUxuDB2JZ72faKR+vyypKkZBOf1sX57Ifoe7W8JJhbwpE2ddCBhzjTCbB0fr
         4ROA==
X-Forwarded-Encrypted: i=1; AL+hErFEYDnFnMnhwJdAQrNI4FEEqEWvBio/g0P5tK4uasguT5quw00o6vd57h4cLUL+ObSqmrXL/MCf9fTdxCcW3dYu@vger.kernel.org
X-Gm-Message-State: AB4q+uF+hJ38nC+U+nZ1Z+/ebpdqd0mQVc04EfuhXO2tAH+u5aKw1Aiw
	0nVt9n0Q39V22HRXV+5K57PHrwfoJBCVwhCqVHl0HixN0iiPIPe8WoSz
X-Gm-Gg: AZFdTZdRozblS2TAeHQ3lPCyL9CqTj5ESJQmJqLR3W3ax/ZYEDwJcjORFKsmKKOGwO5
	XgofUMLdFa3xORb28FCkYmU8lJUlUNTV1tV0LXQDMG+N7tK9rcJcoOZnaC/InWdmWYa4VBrUW1K
	CjlQS/a1fIpsATV/TXr64QS0877kaCsi/Oy3Wxm5wgEKFL9+JJF0PBqwr27Oj5X/yy/QJrHoBAt
	MMrhhD+F7qAvKS7pajStTQ+Rkm8je9Qd/Pg8A+CdZjzsv7g3rIs4AnhgloOxHOK8pEgtVsASDq6
	lygaXb2FD6MfSuJflyjSpXrGQmN0xhzb0UhKnHmdfIqJNggGeACdZdkNExXNkODtLw4yw7WJ8kV
	ueV4MRwIjUyMdI0eiVhU6c5955sYrDuoWynRdzpuyDBRU6ZvPrUuNrIo/xzhVt9EiWFKBjmhjBK
	WGrS+IGSpiGq2csrsl5M8utyY7qToyecFkbVJTreuD2RUIGXtEwm6Ei0i2NzokLzhnDxQyHah8f
	BYxxl1zrE3r/hwWb4yEd2H63Ak7l02jJ4bDZT4iY7791SPtpVXqBEtSv6G/wfYkbnCXbw1/KIkq
	xOtdtCwjiybntZl0d/ke0eiRNcsAGT83soIRsZznxlNz88HiPC9Xg2DOipG2UipHSPX31Q==
X-Received: by 2002:a17:90b:3d84:b0:3b9:90e1:f4e9 with SMTP id 98e67ed59e1d1-3bbbb6bc275mr4179286a91.27.1798013016066;
        Wed, 23 Dec 2026 00:03:36 -0800 (PST)
Received: from embedsky001.tail6d6b2f.ts.net ([183.34.142.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm14711391a91.15.2026.12.23.00.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:03:35 -0800 (PST)
From: Yonghao Zhang <hyz3367@gmail.com>
To: mathieu.poirier@linaro.org,
	andersson@kernel.org
Cc: arnaud.pouliquen@foss.st.com,
	linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yonghao Zhang <hyz3367@gmail.com>
Subject: [PATCH v3 3/3] remoteproc: core: Factor out rproc_release_resources()
Date: Wed, 23 Dec 2026 16:03:19 +0800
Message-Id: <20261223080319.1633948-4-hyz3367@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223080319.1633948-1-hyz3367@gmail.com>
References: <20261223080319.1633948-1-hyz3367@gmail.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>

The sequence releasing the resources acquired at boot or attach time
(resource cleanup, device unprepare, IOMMU disable and release of the
cached resource table) is duplicated in rproc_attach_recovery(),
rproc_boot_recovery(), __rproc_shutdown() and rproc_detach().

Factor it out into rproc_release_resources() so that the teardown
sequence is defined in a single place, and simplify the
rproc_boot_recovery() error path accordingly.

Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Tested-by: Yonghao Zhang <hyz3367@gmail.com>
Signed-off-by: Yonghao Zhang <hyz3367@gmail.com>
---
 drivers/remoteproc/remoteproc_core.c | 66 +++++++++-------------------
 1 file changed, 20 insertions(+), 46 deletions(-)

diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
index 1abe640ea3a2..a9adc1fa9aba 100644
--- a/drivers/remoteproc/remoteproc_core.c
+++ b/drivers/remoteproc/remoteproc_core.c
@@ -1775,15 +1775,9 @@ static int __rproc_detach(struct rproc *rproc)
 	return 0;
 }
 
-static int rproc_attach_recovery(struct rproc *rproc)
+/* Release the resources acquired at boot or attach time */
+static void rproc_release_resources(struct rproc *rproc)
 {
-	int ret;
-
-	ret = __rproc_detach(rproc);
-	if (ret)
-		return ret;
-
-	/* clean up all acquired resources */
 	rproc_resource_cleanup(rproc);
 
 	/* release HW resources if needed */
@@ -1795,6 +1789,17 @@ static int rproc_attach_recovery(struct rproc *rproc)
 	kfree(rproc->cached_table);
 	rproc->cached_table = NULL;
 	rproc->table_ptr = NULL;
+}
+
+static int rproc_attach_recovery(struct rproc *rproc)
+{
+	int ret;
+
+	ret = __rproc_detach(rproc);
+	if (ret)
+		return ret;
+
+	rproc_release_resources(rproc);
 
 	return rproc_attach(rproc);
 }
@@ -1816,7 +1821,7 @@ static int rproc_boot_recovery(struct rproc *rproc)
 	ret = request_firmware(&firmware_p, rproc->firmware, dev);
 	if (ret < 0) {
 		dev_err(dev, "request_firmware failed: %d\n", ret);
-		goto clean_up_resources;
+		goto release_resources;
 	}
 
 	/* boot the remote processor up again */
@@ -1825,22 +1830,13 @@ static int rproc_boot_recovery(struct rproc *rproc)
 	release_firmware(firmware_p);
 
 	if (ret < 0)
-		goto clean_up_resources;
+		goto release_resources;
 
 	return 0;
 
-clean_up_resources:
-	/*
-	 * The remote processor is already stopped, so clean up
-	 * all acquired resources.
-	 */
-	rproc_resource_cleanup(rproc);
-	/* release HW resources if needed */
-	rproc_unprepare_device(rproc);
-	rproc_disable_iommu(rproc);
-	kfree(rproc->cached_table);
-	rproc->cached_table = NULL;
-	rproc->table_ptr = NULL;
+release_resources:
+	/* rproc_stop() has already switched the remote processor off */
+	rproc_release_resources(rproc);
 	return ret;
 }
 
@@ -2048,18 +2044,7 @@ static int __rproc_shutdown(struct rproc *rproc, bool force)
 		goto out;
 	}
 
-	/* clean up all acquired resources */
-	rproc_resource_cleanup(rproc);
-
-	/* release HW resources if needed */
-	rproc_unprepare_device(rproc);
-
-	rproc_disable_iommu(rproc);
-
-	/* Free the copy of the resource table */
-	kfree(rproc->cached_table);
-	rproc->cached_table = NULL;
-	rproc->table_ptr = NULL;
+	rproc_release_resources(rproc);
 out:
 	mutex_unlock(&rproc->lock);
 	return ret;
@@ -2140,18 +2125,7 @@ int rproc_detach(struct rproc *rproc)
 		goto out;
 	}
 
-	/* clean up all acquired resources */
-	rproc_resource_cleanup(rproc);
-
-	/* release HW resources if needed */
-	rproc_unprepare_device(rproc);
-
-	rproc_disable_iommu(rproc);
-
-	/* Free the copy of the resource table */
-	kfree(rproc->cached_table);
-	rproc->cached_table = NULL;
-	rproc->table_ptr = NULL;
+	rproc_release_resources(rproc);
 out:
 	mutex_unlock(&rproc->lock);
 	return ret;
-- 
2.34.1

