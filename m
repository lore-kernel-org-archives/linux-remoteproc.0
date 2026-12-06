Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581463;
	b=KJuMM36k4HWDVd9sH5MUe83emzGEJcT7Pl7Kw3y0VUTOBpP1bfExNjg8Ps7Rt8eh81Li
	 Jw5sZ+0a+/hUhAwF2l7FzDESedlVN1enGAefCoP0PQpyv8Y8556/3xXfXytIpn+g9NRmN
	 L/7UrIO7sJmbtekpWXwpFS39gNbXLbtiMPvz5bShqCCbKzxWa/iZElOvFTSUTcPB3h66B
	 vYiLsvxtuGWpRKjmsRHzCh834hkUYpLeZENMqDKQZe3Yvfth7mNxXyT9gzFH0hmC24uqz
	 UO+srIj/yUy5a1x0flZYiS6ML/swiRT0w9EDPVpjSWR8W4qvRokGPgvxUQOxSUf1V/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zFgqZZ/QvPsBmAAw+qE2mW8Ppw4UCRHhSwZh7Mf1cBo=;
	b=IXkzkQ9kgszYHg12piAc3oH4kMEzSxu+Pia1H1SGUm0iVUadq5q9gC1+CvuhemFerYuQ
	 YPX5lJ23FxibSeG8HO9Mbx+LHOoaazFT3f5/rh5SAoNRpl8oX5ItNdHEa4K6YClRzd7ZR
	 QmfwrlTC9FCoDvxb9FKtgV9aQBkw58bTCm/dISBG++CwCA8vj4KIJDOC0P1TgN0JPkR7S
	 Qib1NYKu7xFXvkDmwe5KsNSdnUtbhpZ2jFwPaqdUO8Km2rGxkWxaowTorW8I10jXnfFZj
	 manO5MnHNMPHDHf6lzTmLEIBKVAcl3kO4YfOlfQDXZeSshtmMMeKzIV8Z4xoZY1DmKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zB2Q+XmE;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 620E6606A322
	for <linux-remoteproc@vger.kernel.org>; Sun,  6 Dec 2026 18:24:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 620E6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zB2Q+XmE
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38699cf08dfso3883545eec.1
        for <linux-remoteproc@vger.kernel.org>; Sun, 06 Dec 2026 10:24:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581461; x=1797186261; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zFgqZZ/QvPsBmAAw+qE2mW8Ppw4UCRHhSwZh7Mf1cBo=;
        b=zB2Q+XmEKe0VPECOND4Z8qdd/hgVZtiqG9iqOgMAp93m1qq2JbpOLWsyYQ56e7WKNq
         3F5ZDwmDTkb3uBwuR9QVJ6Tx6mNEbunziV4sEUZUpnJ8loVnpwKg7p/gFY8XwG52BPlJ
         EWHXSipAgesFnicTleLI2YxI51ujRNwVzVMxKTG6eEcIIgr/bbd1x9uRZLI7m7ggRKGv
         Wr8Du7HsZfqBKdNu3pxEI1xHWl9VgJjULRlJdAhc0nzFDxFGPo18dsJQWwvu7Lhon7Yf
         a72JqrR5X6Id6lFQP4Ew+e1jhMiBgdJAo5MFgM4mK5Ebzqn8lA91llQEDx4IM1yigNCf
         eoiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581461; x=1797186261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zFgqZZ/QvPsBmAAw+qE2mW8Ppw4UCRHhSwZh7Mf1cBo=;
        b=mIYEHtxQzsHJJzaCktWdTGTlLKz2IFJHUnShem738agaAG3vEPV6pn/sOX69Wgmsba
         J33IWvdGCIjh65eWYgS+Obxb+4RcHW8B5yGPTi+kwMAx7JMXU+2lGUW7IfhOW8Qy4VqQ
         x6HzaDd5+i8e0tcYK8oD035QQFlVq08MjtjDZNfptofnHtb9HUeN90lwEtin0lcIzCIb
         Kp3/FxAx3RNAxRF1vQRCtGCj+VKhRJMIEv1NYiVtUaxfLcZ2YpW59/Q5OCRMu+qJ5H1E
         ZREQkhRSadS0LWxZyQMo2mHl9Bgln71FzPVK/2NeCCYuQOhgBuf1qwavcY61CvZudLNh
         VGMg==
X-Gm-Message-State: AB4q+uEe34Aj7mMxFi1Z+HUjgN8kvJdl17GB4/inheHSqeew2Xe8P+hy
	ZVXBslRaSUaXZ3mx8OcrOsNTNuG+Huu82zQgWf7GFYZNN8yVs8OW2dv/1R7Lvw==
X-Gm-Gg: AZFdTZfDdObreOY8x3tQ1oUSiuqynS32iAFJFeCO1lXWsUjOcc6vm8BL1RiLEHhsPkA
	aZgLAaulXL0G1leTlySjUWU8oFnf67As4K7zH8kHKZcT9FjNbRu8xJJQROfOliYfzDXK6BPI4AP
	+EzIvND14tFWSybijIcSYiiO2ez78i6qwuaIqdXpLUIqMs7DkvS6CrIWaoKlrCY5x9+yHuToY2K
	z9VfKPUfmG46jmGvrGKqp03xrBcnJtmGqO9aUyBRWh0pYQtApdtwCwLsixXkPTXs/O7ftiZrcGY
	clisEUZTpN9CXjpEbKCYOfhMGkUGp/vubO2TLWyXe6gEuGcw5cwC5mYGLjd5mYFOIyKhEfjfIZd
	SW/B3g6LRiYXGaMT8CwLOqgFycOyeViZdclIrLoe7g9E6T8gGFTCQqoaS+RgutStdt+8QJVGe+g
	CF5JcfadhTqzGXTyDPU/ch2iUxNEj6F12+3fTCuecFHmDtsSiUUjTHutw1u3F3KKd5SI5dv/v3T
	EKQwiMJ4jFEG/SYiI7ZyHnPAlMH7ga+Iyy1fHfn9Um9LA9FctDwPhl7RGsX0Hm0ImHJDpXJ55ZW
	x7JkSkHH+H1kTW3W3CrbjFI5lPgNlyK6pFjzeImjOuHvBUg=
X-Received: by 2002:a05:693c:60c6:b0:387:428e:611e with SMTP id 5a478bee46e88-38752147b1bmr8857530eec.23.1796581461450;
        Sun, 06 Dec 2026 10:24:21 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:21 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: linux-remoteproc@vger.kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Shuah Khan <shuah@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v1 1/6] dt-bindings: arm: aspeed: Add ASRock Rack B650D4U
Date: Sun,  6 Dec 2026 23:52:59 +0530
Message-ID: <20261206182304.105150-2-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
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

Add the compatible string for the ASRock Rack B650D4U BMC,
which is an AST2600-based server motherboard.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
index dd7996960de3..ab46a828f9af 100644
--- a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
+++ b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
@@ -81,6 +81,7 @@ properties:
               - ampere,mtmitchell-bmc
               - aspeed,ast2600-evb
               - aspeed,ast2600-evb-a1
+              - asrock,b650d4u-bmc
               - asus,ast2600-kommando-ipmi-card
               - asus,x4tf-bmc
               - facebook,anacapa-bmc
-- 
2.47.3

