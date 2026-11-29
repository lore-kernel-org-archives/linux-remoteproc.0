Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952221;
	b=c3xOjM1jE1cJtgaweiZ5zdyHfuZBWkrt55hARgXAXcFiIxaA7mVWiZU3gXJsf9eIcvyh
	 /1XHWeIdynno9EBxnPKuDJn/wBxYPgCXDFeItffnmKWHSbzPsTn+l0w2j7V6mDAjJsxGR
	 72wG5N7ro2DEIA+Bw5+R7GkO0VWJ4gebXoBofxBbpOKSd6vmkbSfq6CoaiiUV9l5rugk9
	 IteLfBjWx1StOOI+8mFdclLSvEpGYZ4N5a0EYmn84Itz6jiSopq+2nonBrNlqpsUfqT75
	 CBUqi0048AiW00gXcJ4QURsMW6JAlH62SpHXckQLP/1W7TMaCC9w9vhy8Sd8DLXiK2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IPxhcaAoHLOv2Tw0ZjYVkprTnSL5JjqTI8pXQQM267o=;
	b=i36rwx54kWsrpjfB5lR2f8pR4o4hIpBHJbfw+IKjIV9QrpQ7J5jUGEgwQDm6Ovdgvu2s
	 k9i+7V71nNoOUGlshX2/R2AfJnteiq1Epjd4ENiX+PIUOZOrAfRcLoEIGmd+CMYhYiLdm
	 QNfneKuq5PzmHNlsPFpgPmrOYsZxBOPPyYtmcxhVepuc/JcIdZiEuQIxLj/HffeHRc700
	 r6HeRwQ6bDNIXx6fpJykLImvE26LjtFutQY2pfpFI9x3baZ8uOoOQa0mhnwrCjysYbxIB
	 AmocHwdd4irz8Jz5vHKGENMsVIYz+zQfepBGD649WwreLmFAW2C5+HG+zvVqUY1a//A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cS3GBw0f;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A585B606A33B
	for <linux-remoteproc@vger.kernel.org>; Sun, 29 Nov 2026 11:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A585B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cS3GBw0f
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso167202f8f.0
        for <linux-remoteproc@vger.kernel.org>; Sun, 29 Nov 2026 03:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952219; x=1796557019; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IPxhcaAoHLOv2Tw0ZjYVkprTnSL5JjqTI8pXQQM267o=;
        b=cS3GBw0fypg2UMxtiMDBFyWqRvpO/EH08GEi/kL7F2NTPmkDOd0T56ZMengB1NWUX7
         gxy0yakPlHUYMJlWDEtiLVNovnI9ZG4H/72TaV9n71ROZKvZYtly6nII02EU0AWca3SJ
         Q3BkmH2ih02997VSQkpZz7ipzaR17fIOKITdtaOyPC4TsTJRjnLow9RScRI/W//Jw1xE
         tBCmTPVwWje26nHnuWbVqcpomYKWDwZvLKvtwPkonYKJQn79KvqvJf3FTxmiEo+PNeGY
         A2DhWgDL+ZSOi7MQMWxvOVTVK3G5I0PIVhsOaZUDgnVNcwSXvWJGI6V7EBvFbK7acLed
         TLCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952219; x=1796557019;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IPxhcaAoHLOv2Tw0ZjYVkprTnSL5JjqTI8pXQQM267o=;
        b=jXmubz6DvN58pxASrgfSwuONG2xB6ciDdu6UpjfYmB855mGR76hI5+vv2bh40IAmUK
         LbhkkPny/HvMEvGj0pj6HBLSkfxtV4CH30PkZYGRDtwq3Y1uMoQOJ2V4WUAhdDpoe1SL
         kmgqDGhmXmbFNQXlG3uOfcMp8Z03kE2aLJw0yoJT2CqwUFg/e0MxXTlYFW0DNLRlOStl
         ooP4XxL4E89wZT9oeNXFEdlTbh07O5lj0LxO8lTTPX8FXxzatA7urkz1H39bobUze9R3
         qhUyG7mcYfUc5TIqAhcFFXSG5AK19FGlN8PR5i3u2z5b8FL/cD1p+HG0GGnBv88ITjf9
         Amkg==
X-Forwarded-Encrypted: i=1; AL+hErGtS226iYG39rb8HKqPwUoAWpi+8Whkp3Ahf4be5h9weoymLKlcZhXeWmhtL0y6IEKs/nD7FEukxuORYayEvY2Y@vger.kernel.org
X-Gm-Message-State: APuU4Z8TxOng8vyl8WypPIsoJHCrCHLfKzdRq8o/M1PyEFsovluKDpDp
	cSArAzbiHkVvZzj89Xe5dWWAu2Wqjdn0+6t7jGUMuvtxCjSyx/o5bjppaEPzGQfD9Is=
X-Gm-Gg: AZFdTZdyZ/CvB2C+oLwqtTN3NOZH7YC/gSYLIMsyXbctKKVK/ofKcQ7CURciW3TnOpA
	bBv7jAVBO+BgqABiegMxyJczYVNJ5+B/c0qLfslf08r+PuOzblmenUjtwPWkCaen8IbWvZxO/GM
	NtbgpS8qF4kirZHhvPYoxHhGvDe8pGhVHolOS4ClVPFNtcn0EcTimt3Qg6yPVEdBFkCy2dDRu/y
	lJktv/IvuBE0i9F3lBjWhj9aKB9bsQz9WEH0qSCYXl8ukH/l7mt3JWpxhPcw/PrekyNQJTR+Hzl
	VN8YjGplw+li7i4qwCHxXXX2OX50BmSX9O0eKjV/kActtYVyI/oDnWXCGbYsVI/IheSupIPy9Dj
	FsK+zqxvIOTu6lXWHUEAWLGfMfoUE4BkcQk2LzXKT8gEHb7T5dhxsOP8ZHCPevhBcAIOeHpA8Lj
	Geu5BWv5pWzTYJqngnuG2GzZNDhGtFwYdiKt2LXJqHsqZm5wy42MV1Wb3NYeYd4tHnTeEXX3J6t
	icWd4of7QYqenNKz80lvoE3AnlessJ38ho6nTErBwF7cztAiusMx+CEI82YEBXryK2FlqBdgihG
	nGFo+QBewXHB2sk9phNDGmHLAvS393cZ8qFPA3OhFT+zSsrTRpira/81NiVkP0k3397u/uKa9c1
	AddDAqDGltptPLekt50etFWSu2VJfA3sJa7sLfYvrOIl3Z56V2w==
X-Received: by 2002:a05:600c:848d:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bb88940f1bmr599635895e9.34.1795952219141;
        Sun, 29 Nov 2026 03:36:59 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.36.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:36:58 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:34 +0100
Subject: [PATCH v4 01/14] dt-bindings: remoteproc: k3-dsp: Add the L2
 auxiliary and DRU regions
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
Message-Id: <20261129-thames-v4-1-003b1e3365bf@tomeuvizoso.net>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
To: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
 Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2

Besides the existing L2 SRAM region, at least some C7x DSPs in K3 SoCs
have an additional region called in the documentation "AUX L2 SRAM".
This is just some more SRAM that is accessed separately.

Also add the memory region for the control registers of the DRU (Data
Routing Unit), which allow starting DMA transactions and polling for
their completion.

The two entries are optional, so existing device trees still validate,
and are allowed only for the ti,am62a-c7xv-dsp compatible, the C7x
generation that has them.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

---

v3:
- Initial version
---
 Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
index 8b1ed384ef22..278b88b7f906 100644
--- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
@@ -122,11 +122,17 @@ allOf:
     then:
       properties:
         reg:
+          minItems: 1
           items:
             - description: Address and Size of the L2 SRAM internal memory region
+            - description: Address and Size of the auxiliary L2 SRAM aperture
+            - description: Address and Size of the DRU real-time register page
         reg-names:
+          minItems: 1
           items:
             - const: l2sram
+            - const: l2aux
+            - const: dru
 
   - $ref: /schemas/arm/keystone/ti,k3-sci-common.yaml#
 

-- 
2.54.0

