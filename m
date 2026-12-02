Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237765;
	b=mmteL7NXYaQ6jztisadyWj6OpVZn3L2JD3QSWywo1HKQhp8uNeJ6q+73ptczyqghjeD0
	 x7L4mYZrH/l30cKNbPnu05ZROOm9IjLjz+zuoYzx2ssGQn7gaSiuvUNqwW9V73Q4J9896
	 acoplGFKluTCRFxCC2SoUDMBkypyZVApl6nWa7GvWtrO7nSwezz3zlksJJivePAsSc1VP
	 44Tk/H/MixwmOc9aPy/+H3wGSV5eLFxwJCi9H+1rBWq2VKubeg/eyHI52gnATqfybGIEd
	 VZr/QDDNpejHVCMlSX9HxE+qn3CF7Mrvq0DXq3CQAYno1qNV5zTgrzu6IBxzBBd8cTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=nvHQZqt/FKG/6ru9PVnem9svzgvGNGqF7E4JDxztfWs=;
	b=mgTJ3GFyFYMJDTGFn/CtvtcAGbvDgKtqPbmcAfSyANbnJ2LVaX+iuE7QSrfbbiHFd6sm
	 sdyW3O/bB5Vc5jakXKcpRAnwZQOGHL9RhaBZho9QK6R7FD1cMEdVSDFjX7vJpgkgK0U/Q
	 2E9If8jO9qtPKtin96420HzSKHOumIVmXEvSECxOnWEyYLOto1TwQdfwTIJP1q7S06JhG
	 1hWVc4dqbVno4fCggRmiYnrJyvSwixbcaHCJy3zn7Yimb+2MiZsBVzb8kuS5g8MXshS+k
	 OvlSF/oIaj9Nqwpf0gsTtNzyNEdA7Dqiec+0KggEV0AK02se7HF35mDr/kwKLzkQImw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h301s7mC;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D91C7606A32C
	for <linux-remoteproc@vger.kernel.org>; Wed,  2 Dec 2026 18:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D91C7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h301s7mC
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385d8a00598so23199615eec.1
        for <linux-remoteproc@vger.kernel.org>; Wed, 02 Dec 2026 10:56:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796237764; x=1796842564; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nvHQZqt/FKG/6ru9PVnem9svzgvGNGqF7E4JDxztfWs=;
        b=h301s7mCuH5eNaOkQTipcdXF1hCXemba0jKjsbg12RMoAP6FRiQ9gAj9U0HcZvIAWb
         5PzXM1U9BeeaDFg8m0zRYQ+sB+Vjn+y4RZ0wRLmzbe9k1tfUHhjUGh9xtsRpfp5ODQqw
         6d8BpGM5DQtIDyTVtItho6ZniK3KnqcntQ3Jay6r3vZ4WTcD7zyunQsm1EjuNJw/khcO
         53i9SbN+IijcUc5Z1kGUHB8vG7gJU9SA0moCmuEt9T0864wA5FSVPFo9YnpJNTccQEjj
         IoWaIxrZh+6A788IzrajWP3yg/rqsdL9I87caGv5n9JsxGrCfLKZ4Enbdj/KvkOIMDjm
         Zbzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796237764; x=1796842564;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nvHQZqt/FKG/6ru9PVnem9svzgvGNGqF7E4JDxztfWs=;
        b=LqXHNIVXbpRSGllU0eTtW406yey8jA7R9LqXOaPXCVZkbp3UKpPbiqANAu3jQKLLDr
         y1UvcAXt4cnUop+QLUxOncb5CTC8MBJpFAKC4hRNAEjv6YWwYGiePQMA7kp4JHuUKzoa
         HgXT09R2Q7fKmnd9rBDLGmMW0U+VBoCbvCyVkh6eOQBJFE9DOZp7cdwhdmwAKkG4Nyji
         1W0d3ORWoi9zIN0N0+8juzjg4/NitzxLiZuBwxa87YSb3rAioamfsnuAemnfTPE1IcrY
         iJdcWrxXDAHWxYuKPy9tMMAlbHSb197OB76c1T6Y9Vo+L3LV6K5jRQ2062nuwlyo+JbH
         rXEQ==
X-Gm-Message-State: APuU4Z+zjA2acBd1wQ12x3YC6dYfK5d4R4rtF20EZs+6xguONJc92iN7
	yiEIybVZSeeif54VaNpE/ce9cEzn4B6R3Wp6WskZwYkSKiuGPFx2bObv
X-Gm-Gg: AZFdTZcTSEBGEt5Mla9dcFzAY4arHrvIe29NQij/9ZOEQe+negXAXekLs3JpTA9C13i
	whHcxrCi5R6eXqexgbqvdpf+xy+ICpjGFmlfX54RzHjwNj65pWbuBmhV6Xp71LM2+NdL8hrRX69
	V4O1UKvwzs+NcvX4o23wkZdi7iOugedUu4gzNOSEMMEmo5fjL4R15MmfPwFFXGWd71l4fRCC4wo
	AhRxr2qXyqw6EoC4butKoOWjNtydGuzVyocIu7omeXF31AxaaVQiPxGoiL8vSe5H23OZZTyaXR4
	87YSlMGnMpgnNZNC//KufawKpeHdkzfarJQBvyHTKYeSn3Kf7GDjTixpCaMVzzm4GTMqUHj34Q6
	cr+XvzYAopOLHKrwLuwdmG7S4tJ75csKq1juoGzdU0cSAFfbfJvCsePYfQ6FCGXiBVf8l2joBEb
	lMTjuUsfhwWLaCWKXCrUKhOPpy/zvwMDYtN2/MqmyQqoqQKhZh3iYSeRegzlTWNeqQGlrnXy0Qo
	8i1nVRKf9jajz9tN2hJ9w3xuaG3Kfcy0ZGwM9UmaOYJ3w2SDin7QbuyU44yfXbMzdykxA+TVqwQ
	0TPI2IZ7oTKaPramvLYDMpIVddHMK7oOt34=
X-Received: by 2002:a05:7301:e0c8:b0:386:c724:cc68 with SMTP id 5a478bee46e88-386c724ceb2mr24787924eec.2.1796237763844;
        Wed, 02 Dec 2026 10:56:03 -0800 (PST)
Received: from JMD ([112.133.220.140])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm82811147eec.17.2026.12.02.10.56.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:56:03 -0800 (PST)
From: Atul Akella <atul.akella@gmail.com>
To: andersson@kernel.org,
	mathieu.poirier@linaro.org,
	s-anna@ti.com,
	b-padhi@ti.com
Cc: linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Atul Akella <atul.akella@gmail.com>
Subject: [PATCH] remoteproc: k3-r5: Fix integer overflow in SRAM address translation
Date: Thu,  3 Dec 2026 00:25:51 +0530
Message-ID: <20261202185552.75-1-atul.akella@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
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

The SRAM address translation path in k3_r5_rproc_da_to_va()
checks the requested range using da + len. This addition can
overflow, allowing an out of bounds range to pass the check.

The offset is also stored in a u32, which can truncate the
difference when da is greater than the 32bit device address.

Use a u64 for the offset and validate the range using
subtraction-based bounds checks to avoid both issues.

Fixes: ea47c6887b6d ("remoteproc: k3-r5: Add loading support for on-chip SRAM regions")

Signed-off-by: Atul Akella <atul.akella@gmail.com>
---
 drivers/remoteproc/ti_k3_r5_remoteproc.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/remoteproc/ti_k3_r5_remoteproc.c b/drivers/remoteproc/ti_k3_r5_remoteproc.c
index d7d9756afed0..13795c753441 100644
--- a/drivers/remoteproc/ti_k3_r5_remoteproc.c
+++ b/drivers/remoteproc/ti_k3_r5_remoteproc.c
@@ -567,7 +567,8 @@ static void *k3_r5_rproc_da_to_va(struct rproc *rproc, u64 da, size_t len, bool
 	struct k3_rproc *kproc = rproc->priv;
 	struct k3_r5_core *core = kproc->priv;
 	void __iomem *va = NULL;
-	u32 dev_addr, offset;
+	u32 dev_addr;
+	u64 offset;
 	size_t size;
 	int i;
 
@@ -579,10 +580,12 @@ static void *k3_r5_rproc_da_to_va(struct rproc *rproc, u64 da, size_t len, bool
 		dev_addr = core->sram[i].dev_addr;
 		size = core->sram[i].size;
 
-		if (da >= dev_addr && ((da + len) <= (dev_addr + size))) {
+		if (da >= dev_addr) {
 			offset = da - dev_addr;
-			va = core->sram[i].cpu_addr + offset;
-			return (__force void *)va;
+			if (offset <= size && len <= size - offset) {
+				va = core->sram[i].cpu_addr + offset;
+				return (__force void *)va;
+			}
 		}
 	}
 
-- 
2.43.0

