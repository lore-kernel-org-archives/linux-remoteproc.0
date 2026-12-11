Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007695;
	b=MmJEAvwulcVfY7cQBoyhHK2sXgwVRA+OkjfgnEmQMaXwsHznEz2w74qF3iUkpBhb9Gsw
	 OA6+j6m+H/a+TppvhEsrnoFwD0LZQXvvQWRftUP5SjdApHPe1g9tzBcySfHDkFB1aNcrt
	 qKXnnAOUIXk+uPdC/LEzomvfaq2j2nLrBA3f8bq5+F/g7t+U9ioD7716ig3lVEwmivt9g
	 cZhTQqLLnxOOPegh61oBTHkkqds4EeFnzHHdb00NrDS/pEpR9paM50XGeq4VLyqA0xLep
	 BZPHgSnchBTs5e69Tf7eIUok1wiWmMSyATWBNR2z9XgqjKO8FmU5PLby/1jEGHxn9Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=3dNEwetdJLiniYbLSKvXd/RrkrtSSl3L6HzQU2Yq5+s=;
	b=et90y3FqG8c92wHnxgcxqf7wAEmWuqFQOWGggdA2xxXlRybCDyfG8RQBObv1JSqrhuq3
	 prDXhimy93x14MHI1jsO/U/Cx6KcCelfjMzB9zs7lhY2rW/bvJmIVOQNSa0N1p4sOgPIv
	 JRlumQg2FVurJEIYI+Dx6FU/GlkAdz5WotkQ+q7L3zSdTIcwn1qAY7Nkc0/YkWXrLBYUG
	 h5dUSn0kr8Lc0kBdOM6JEzgS82wsO79aUcBr13+AKkhBhD4VTYeU+pNrSt3JaZBomX+I1
	 V9FRRjov8DA7jTd6n/vyoECyaBRxU6nK8ZWE5S5usiARGwDLbv2wRsQ7ayQl/zivdDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xZbE5x6w;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F31606A32F
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 16:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71F31606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xZbE5x6w
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso1333790a12.1
        for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 08:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007693; x=1797612493; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3dNEwetdJLiniYbLSKvXd/RrkrtSSl3L6HzQU2Yq5+s=;
        b=xZbE5x6wMwKYMNBmSv+XQdGbB6/IW1gpiKtZDmik3FpYzLan7jf86sNzxiFoEsbUdl
         yGsdxeaUCu0bMj0r2/8dMOIrLjEEaStiMsh/m1gFIsTDc0Ew3qI85ev2b1IS346aBdDD
         vp4ukMXlxOhnUYewdvWToKmOitSbrcOtDLCbWthQDyWaFjKaqbJVISq5LWv4DNSZ5KoR
         z8iTtwxn9FqX/juhgyLt8kP7Ydd/M8z27SGtvPkVbWU6KjhvEDDgTiosx+qz+pbPQuzB
         7rX9L5r9kiQT/m+qJH33j6gYd5ap8Jzk43aLQHrPzZzYe13t6c1Q9wk9gJnjif89BkwU
         6eHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007693; x=1797612493;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3dNEwetdJLiniYbLSKvXd/RrkrtSSl3L6HzQU2Yq5+s=;
        b=tn7GZJHyfGfN+6KDNIZG4vX5Tybh05KnQgUf1ooRorHeU6DPbF5QyllBGwezoxWfrF
         m/rumau4LkgL3/F1TQe20MyqBAyxhvLDvWLYK5w/gRkY7O0XVarV5QNEirS7FVQSbYMr
         8gmcSZkhE7rbm6R/9oaKTYRys0UMiu+MvAVrtEzICALBgRRqiSlaDEKf8WCYBOfVmVkE
         s2/k829FWqQPtURXOleVbXX9whTDoU51bbHM1zhPNgF7CJo6gJ6n8sFmo/Q1JyJrsaMK
         mV1hqVrrW55a5l4pA2i2N2Tm5xJ0BNTOfE0fI49WV9mCWGp1mrFiOwSIPDOVXUfmuPo2
         YIHg==
X-Forwarded-Encrypted: i=1; AL+hErF8qpLkRWCky4sS63SaPHZq8bzYLKf7iMXsHKTfIQuRj96tMEtxFymqiqr68edctcAjrLRB8eelXnZ2r3/bYB74@vger.kernel.org
X-Gm-Message-State: AB4q+uENLk2dhdTzd1zYTUEYOXz/DBlR+9Sd+hZ5PxztCA8c8CaHopAr
	QHVES/QYUvUs922YNRyXivD8LdbDq9vyDFokd8IiinYXsmtXAhlKLxDg
X-Gm-Gg: AZFdTZeVIn+Ypt9u1zGLZ1OF4rbE9yhl0GI77Ijh5UoYbapuSZoCR2zHw1vUOEWei8h
	3txF8ngnhW+/q6W7MOdod3LWSeP4vje2JOFp0NGWcIE8RZTf1fCZFT66EF4Y08EmccgtoWjW6VT
	LzZ/4Q1oF4tteK8ukKsxDXkEUdw9SAPGde6gb5srw4NyJOYK9yXnAPbS6KJByimDjjXxuT/XboJ
	NKwHfZltZM57ncdMmFwYXq0+50hIJjyTJ70swXk+Id0Zy4KG617wvGiAuy5zYKDWligDnJ24Qxl
	iRT72dlsgxo55GIJgmx3i3ZtsL4uxwROm7ISAx6qV/XU5gnc77WPniUKbWKJW1WKnWaQGR5u5Hm
	JthBnF1RIliqVwaw11ibrobDkEjaRW5YdX2IbPnBveAg6L7EU0J1S2idnW6kj4x7yKezK6uKNof
	/RXa2MZ2voEKxgwSKb+CbaxEKZ5yauKqUui5Cml5BwgS6wzAvEvv311Jb1VjqHBrLedzgQJhzkI
	7O8IKnVLqxMLHXChdWTiOgq730uKO8A7K/ddbMU8plg9BI/t+lS3rLUhFscGG4+CcLQgnP5aOIT
	4W7zVQ+0yDaLteyAlKBbkM5r3wD3ewLDUR/JT9zcqdU=
X-Received: by 2002:a05:6402:90c:b0:6b6:f22a:8def with SMTP id 4fb4d7f45d1cf-6c16d64eeffmr2334130a12.34.1797007692881;
        Fri, 11 Dec 2026 08:48:12 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:12 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:47:59 +0200
Subject: [PATCH v4 2/7] arm64: dts: qcom: sc7180: Mark ADSP as non-secure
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-2-6373edc3cf60@gmail.com>
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 stable@vger.kernel.org, Erikas Bitovtas <erikas99876@gmail.com>, 
 linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroks@mainlining.org>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroks@mainlining.org>

Mark SC7180 as non-secure so user can run arbitrary programs in
non-secure contexts on it.

Fixes: a3d5fb3b084c ("arm64: dts: qcom: sc7180: Add ADSP")
Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc7180.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/sc7180.dtsi b/arch/arm64/boot/dts/qcom/sc7180.dtsi
index edb5575976c6..81aa0edf9dd2 100644
--- a/arch/arm64/boot/dts/qcom/sc7180.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7180.dtsi
@@ -4026,6 +4026,7 @@ fastrpc {
 					compatible = "qcom,fastrpc";
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "adsp";
+					qcom,non-secure-domain;
 					#address-cells = <1>;
 					#size-cells = <0>;
 

-- 
2.56.1

