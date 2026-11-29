Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952223;
	b=PA9XYpH6CyDQcm8yLGrevJ9jDvqiRzpMHrxsOhkibWkEUW3h/9on723J0rAiOWF9fbsm
	 dqQHXW2g+WQJJa/Iqw18q7p9y4kGzu+3whgqVh1ywgpg6g0SD24rwur0o4CWUaS1Mr6M4
	 PkjD07ljIqUVrfGbm2vCZaC5leLeg//byU8E6c4oh8eIC43ompBFhJjqPrl+vyoaSkYTf
	 8pg26BSQOAzqbyU8g/T2sRRHX2AHywDRrq+p7T+IJlH0fPUQ9Y5qI3FXVrdCznUb0kN22
	 5g9YcpDahXWdCuJb5vJDqqJgJg9LeoXBFkKvd49RNHFQSLc6+NmDF6wAtJ0ASyqMwRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=aF+Pv47A/OetdNAJbT7KzFEfJ0Kw1hFbNrAGaO2kH3o=;
	b=2pUjUcUPKA6M3qtvgTdqh4QApN+onK0KftYcChPP782II5xizZe9S991cNei7jofIVHU
	 hZip344lFu/vCJzT1CUUTKg48QkYz1pC4puzUmeyYQ5po2tYUfDNQu2BKI52ba2CrArsc
	 GMSyKjDvhJgdZR0q/ct6eWXBfcjd8B2lov6l7whf4FeEm0nlzjOM90YUFoauvfP4kj0li
	 gUs93O7JO8a5OBE/upl/J6OTLO+YGzngOl6kK3hVhP9osTYQuQEgJHH68inaCVV3x4/xh
	 32N++zFg+UQPFSoNIk6WZtiCTkCeMwhtu2gttVBHZcDZEoZbyw6ms9ULaL1aKCLcq1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tBqXujLN;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E235606A32E
	for <linux-remoteproc@vger.kernel.org>; Sun, 29 Nov 2026 11:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E235606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tBqXujLN
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so97214735e9.2
        for <linux-remoteproc@vger.kernel.org>; Sun, 29 Nov 2026 03:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952221; x=1796557021; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aF+Pv47A/OetdNAJbT7KzFEfJ0Kw1hFbNrAGaO2kH3o=;
        b=tBqXujLN5IgsnoMGvTEcZWystbD2AF3bL8wlBlyWukEqHlRhPZ7mkocsgSbkAzd7VD
         BUfojY//sFqWT0TfKXWKSFFC9+DHWVLW+LeYPuNWCE6hD7UscdB/0r0pD5kAkXWxI9A2
         1Y5EwS96ST9fIyai5TAhPyiVlkqG5k71dGTxHIrFe9HYirGPww+V4PUaBflf0oDngdaE
         OThajX+JYiVXbNEz8eIJnAS5h5bcl25i1WiXePnO6GdIu1a1diLQEVgHM7KokgXsE54o
         6KH9wYyUuh1ugxlEbko3fJCKr5cQlP4V8L27b3R/Uy06Y22lqhiVTYwKghilZQ7v3CGD
         bw0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952221; x=1796557021;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aF+Pv47A/OetdNAJbT7KzFEfJ0Kw1hFbNrAGaO2kH3o=;
        b=dXq9v/2+S+UZNhmkCIPU5mFUhVLJtpjAj3msJPu4+FaEBSBLqlnLfv+m5GT3Wq35ag
         XNpHXIEcv1HNN1ctKlDbjjwqdngbt6JeDUrQNcWtZgNv6DKN/mqzR8NjEfS2vevROADs
         TnfxKPOBsbI90jCnU//0wYI7mEwq9iNOounKe7Yi2u9Dc0xt8MkCLyUaFYyYHXuBKuBL
         jSkeb0Xr7WvirFrWzBT11M1/9tHuiKbioE/J+ZS467CTA5N6S9CwU7F5Fmt419AyIxgx
         RyP3Q+V3gIEWnb4yfkPaf6GoDhKvxK1j6tcBC+JhDaJ90a8V/ODKm2ZGLk9qX61T/OKQ
         jNBg==
X-Forwarded-Encrypted: i=1; AL+hErF9E3njwKL3cbon1qR6Eyw/TxaE2Zx7Wnc8C8Q3ZI78Zf/T6wllaB7p8k/jN+lvh6JuYibd3KO7brFSgxvg1iI6@vger.kernel.org
X-Gm-Message-State: APuU4Z/Gyn7Mue89gW89yqiGx846FiLCC5bfjC6ITqHlowVh3wtyC4iU
	jEUSvEkWdL/H+T4MYYjgmg4lExZW+J0anTwP1+YmAFqbBlzfTOim2k4Odl32ftVEqfs=
X-Gm-Gg: AZFdTZepiLRwKxlemrXeMlhrLXh+cJrvhj4N/ed/cOMsYRSc7F/ycB4TdNNVYIZgv/O
	RCBy6MlN+sU1WU4eQNsTOeilH7vEcsJWO5wGlUfup1yyu5zpTWbUq3W8Z/5Mv8BOYzlBfeuvcSd
	vQiKO6iggT9pgv9k1SvHI0qoJpUCo4UwOIGPai2ERGaiK8HkNCvBkU5kYiUMGvSEiMvpNY+tC26
	V5Fbf32ke4kR9n4xhQuL780WT0kdBE8uVV6Bl1Yi/09gs7vqGvwKV9O61NDTDNODr05Kea5f9S3
	kmV9AJuXU4Q0UVz4kZrKY+M7TYPcdvOwhJNxycl5bF8CkZDGbE3J5whbIWJm3TF/9JdTA0Z8ExN
	gpfFgKoI4Mt1Z3GiNmWgmD9WeQ+UR8cNLkVa2vl41KpDnS2jzMTsP1C9ulmnitdp76mL/ZleAUO
	kFIbNNVIperFhSpZA9SDRgIpxd7X4wAl782kY5V6HZsMeN8jObpRX1y504rrjMLuyEmqitXBcNo
	aONmrlk+Dv21u7UZr/NwI95N7/U+aIDr6KHM+PaQibglThv6FnajdyCwcnXNe7suACgiCjZjvaJ
	duJagGRPLlT2anW7NBDEHrGNeL7MT29v1t1qCoZ2X7T99EbNf2m6a2kKVPj5+thfsKkslmO3kLI
	Zt1/dGjKsW4VvcYsbQPKLh9Qv6W/+2qWdWJugXvFgNUoJJfdkWg==
X-Received: by 2002:a05:600c:6744:b0:4bb:afae:150d with SMTP id 5b1f17b1804b1-4bbafae24acmr202647815e9.33.1795952221531;
        Sun, 29 Nov 2026 03:37:01 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.36.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:37:01 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:35 +0100
Subject: [PATCH v4 02/14] dt-bindings: remoteproc: k3-dsp: Allow a second
 sub-mailbox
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
Message-Id: <20261129-thames-v4-2-003b1e3365bf@tomeuvizoso.net>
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

Allow specifying a second sub-mailbox that could be used by the firmware
in addition to the first one, which is taken by remoteproc.

This is required by firmware that doesn't use rpmsg for their
communication with the Linux kernel.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

---

v4:
- List the two sub-mailboxes as items with a description each,
  minItems 1 (Krzysztof Kozlowski).

v3:
- Initial version
---
 .../devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml      | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
index 278b88b7f906..61aa27a6bdb8 100644
--- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
@@ -51,10 +51,14 @@ properties:
 
   mboxes:
     description: |
-      OMAP Mailbox specifier denoting the sub-mailbox, to be used for
-      communication with the remote processor. This property should match
-      with the sub-mailbox node used in the firmware image.
-    maxItems: 1
+      OMAP Mailbox specifiers denoting the sub-mailboxes to be used for
+      communication with the remote processor. These should match the
+      sub-mailbox nodes used in the firmware image.
+    minItems: 1
+    items:
+      - description: sub-mailbox used by the remoteproc core
+      - description: sub-mailbox used by firmware that communicates with the
+          host by other means than RPMsg
 
   memory-region:
     minItems: 2

-- 
2.54.0

