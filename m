Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660203;
	b=aoCxAMK1YRtRx9TN8hA3/esa3X8B3uJ8smUlJwCAQIWLWEB6gXu0xJqJPMU4ZQIMFRYV
	 Q0CVAqliH+w0MrAqazG2KTnkBlZbVBcZLvrTHnLShbmtZ0+BlKmDUiqFiD2ybl0kHDaYJ
	 DD0LkTluSrDWsnrS0d7fhC2l7Nlgwvf4Lw/hZ4HQ8H6U6SQGlov9OBVn0uMYV6lHocTcD
	 SQyxeNEGvVFV1vfYdKVPBoOslGDMBp6XCfWg2u0YNkhu41DKoDR86KKiTfxVHuwrBC3ex
	 fXwTDuHWslk+cF3t4tUkw2RRy2kr4E/iQCji+HHO2hcZe9Wu2v8rJ2xOHHXTaZVTrCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=iwfxteJKlfflgQye+U8DYaxcoLgzn8WogFudDSXwbUc=;
	b=kO/DNCAJzoeKcGCKSleVgMLIYbvXgSMMzFdr3grrxfC1P4Cv8wK5/Wrks6XmnWXzFMJs
	 KUC2L4n6sNixSh17cCu8NE1iu6hOZ7tii8w2CpneVm52CPqsPJRHzI8J2ULLNCAdgiJMJ
	 tUs4bovlXHByt8E7HqJZRvafn3DWegKsitCd3LTzrbsHtFStlU9ugEtxBgzqPUFrej6Oj
	 Zscq8yyCLbvsFdDvr3qnbo/HDwckHDpvuiUuc5sl/eP3eWhUvhtdLluy/LBZknD0VgN2M
	 xzFxvX5Xfz7Uopa6JCqTgaLVzcN7yuEbofRwxGN0zfSxls9ddkiWODZw6Z7rpD0iImg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ehd+Ne7Z;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6EBF606A321
	for <linux-remoteproc@vger.kernel.org>; Mon,  7 Dec 2026 16:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6EBF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ehd+Ne7Z
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so27909395e9.0
        for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 08:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796660201; x=1797265001; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iwfxteJKlfflgQye+U8DYaxcoLgzn8WogFudDSXwbUc=;
        b=ehd+Ne7ZVP6rdRKCbe4mIUix0/8qjmxK2lXZ7OHlanyh/43enDg3hSzD8nW8RZgXSn
         7hPHbFr5fq3lFhQcYuazNX6PR1EiKqGACUmrZkp12w9LXtoCSM9AZYe63eOd7iBqGbJ7
         FfffFdUEqtFoKV5G/V52qENxi1HJDjGHbAG+HhdWjXbXxB+VBHFZBVE0AXqk0tyctu6x
         Ym9xRzmGziK1dZl8ng9ifulNXVo6akb0zTxVcxLQC/b8CpUvS6yp70hMFzw5weqXJ74h
         x5liMqLDOpJF64/1lTUeWwikgwt15PIqAWVSO6w+V1umeqOo4V6qr/4dSJuDSYfVC46A
         TDDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660201; x=1797265001;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iwfxteJKlfflgQye+U8DYaxcoLgzn8WogFudDSXwbUc=;
        b=QJQLM9RH4jWDG6tx+AxE2HXKAghoaFwZ1IaRvSZ5nJ8s3xf4WESk7W496N4qucO/HA
         /H7Vc680S27CpMXL0l0V3YOm7y5mVJIewoU/DeLttdUYvZy4apdc/UzL/DjKGozw3pfx
         1X2cqt48DUGA/2fTYZc8WmMsM9d5trdGKWDOwMHODmnjDlH0Pz3PDsi35XTgso4CihIS
         QU9ns3MQNdWX6SUTuowAn7QNknrxLrpPJ4QQN95pShdi+PxqByVEP0INifE8iGwPOrv/
         X5ZOSt3SkanG39/RqzMTjZxErJ5dCDmGRHTRGaXQ7+l+lN6q94oq0xbsxPLtV0iqd8Vf
         AqoA==
X-Gm-Message-State: APuU4Z/T0tpNq0nVHexp73fqmGilBQhxSBD4cPtiGIASa8OlyyI0+Gwf
	Od7yMjdnA6IPl86q+FDgUOVSYlhX2iKxZsuYGK3aCoPUflvZh+FSXjjnH5eidJBvyYxjIUaqrb0
	zWRlDTW8=
X-Gm-Gg: AZFdTZeUHBGVgbSwJ+AMuCeQ9jDe5K6nm919Rg126EtT0R6GY7eLhZPlJcUMNxlXe4M
	oilSRTEuRSgt9HhCmekLpyM/R6w8ZJkj5ZdDgGxn8CCU0wdALmVDVmEwPSETkBSycbt6CnP8Qz5
	Q5S5Xmwh3qKu0rOe+UbdR3rmWiOqeiks1+qZZLy1Bea/jAdi8ACMypeZuvUQn3fd1Ur5X2AfMBr
	ny2gIkjRumXWCRI6wOd7Jkzbtd+cqwPqpO25LNcZReJ+sGiLORmZXfMkeA1a4+Bk3rHb85vt5+J
	3mhX6aVPNPPQreC/PkGZpf9xANx999AEnfkQTQTXI8ML+Afb2FZtUSYCnWWmXU/AqkDEf4tWCQu
	OpSw+n9qb7DgeAw7qE9OF6zcyN/mm/Hg6Q0MxN3s4GWUw+gCajs9WSpML8plTa/1LD2KCtqvmbO
	y8+yfsw02Jw+Mbn6AXgzjl4zKPJ3qJqEA+8JPkhRFmVurL3taAozVHdjrEvVODM0XHhHidqzep3
	JOiE+YMtqTa+VE/hzAzJ0c790Q6quB5R68NDLX8gTChc5BwSb2zM21XBsYZ2xnZH8piN6tfU6YM
	HEY1caKCiFpKqLfS5QGrybFv3PlShYVdOqLCFhIfxZyYCqEkRlXtL5pnvyreW/70KZ82vZpyP4y
	2
X-Received: by 2002:a05:600c:628b:b0:4bb:6814:738c with SMTP id 5b1f17b1804b1-4bbeb8d6bbemr230674915e9.22.1796660201136;
        Mon, 07 Dec 2026 08:16:41 -0800 (PST)
Received: from localhost (ip-005-146-085-079.um05.pools.vodafone-ip.de. [5.146.85.79])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbf17d428asm229514315e9.4.2026.12.07.08.16.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:16:40 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-remoteproc@vger.kernel.org
Subject: [PATCH] rpmsg: Don't include <linux/mod_devicetable.h> in ns.h
Date: Mon,  7 Dec 2026 17:16:34 +0100
Message-ID: <20261207161635.719210-2-u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=1125; i=u.kleine-koenig@baylibre.com; h=from:subject; bh=TppDtW24ZyQD3hM1R53+eyfr73IAMLA5Av6Q83BCWCk=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrFtvj3PgGHEl3059g1jV3SeI+sxJKg6fPpVIr6 kwD/SYk/A2JATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxbb4wAKCRCPgPtYfRL+ TmSYB/95Zy8AHP3Ayqy6KkDKt48yeuD2jldPDcrVzk2gQGOTPG3TFYOIkUtVyqIhnWdovhhws7i e/2ae3WoVqMWBQnr/lPYIc5j0r7mU3+SCzijqOvF/C+jQ33pyR3riqTFZG7FNyxCZkqPwIML91l 3W/uIHotqYZcIS5B4Mmy3RG1/o7vnbuVCSDpHzc8qW4X8EVguNwSdQFXNxyZFIJw1Ai1GHRjX6d +CVcFcgLJmqFoG8Oet2DAC+TQg5lBQbDXQgIgceuYSYa4eX/Dz5IMjEhTIXN9kSoABPJ6dtMA4a dtXnp+RKCS1GfV7EvXLzuLv26AQxa4qd8H1bNehdXFCl4KWL
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

The header <linux/rpmsg/ns.h> has only two consumers, i.e.
drivers/rpmsg/rpmsg_ns.c and drivers/rpmsg/virtio_rpmsg_bus.c. The only
struct that is provided by <linux/mod_devicetable.h> and used by these
two is struct virtio_device_id in drivers/rpmsg/virtio_rpmsg_bus.c,
which is also available via <linux/virtio.h>.

So the include of <linux/mod_devicetable.h> can just be dropped without
replacement.

The change passed a build test for arm64, loongarch, m68k, mips,
parisc, riscv, s390, sparc and x86_64 using allmodconfig.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 include/linux/rpmsg/ns.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/include/linux/rpmsg/ns.h b/include/linux/rpmsg/ns.h
index a7804edd6d58..757ae496482e 100644
--- a/include/linux/rpmsg/ns.h
+++ b/include/linux/rpmsg/ns.h
@@ -3,7 +3,6 @@
 #ifndef _LINUX_RPMSG_NS_H
 #define _LINUX_RPMSG_NS_H
 
-#include <linux/mod_devicetable.h>
 #include <linux/rpmsg.h>
 #include <linux/rpmsg/byteorder.h>
 #include <linux/types.h>

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
-- 
2.56.0.rc1

