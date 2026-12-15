Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797374789;
	b=d8XZqfrsQYS2v8R4UHRzdBCz2tm2taHX8/EeXGGCoV7TD+5QX+0JgKOQkQaYxTHDWY7f
	 5uK3SCDopYiLVDgEAD4U/9M099d7Wfr6q+VS+UlXrBWRPg7TMz3tN1io7/9jrKO0e+TlF
	 bAE9IXw9/5CmI4DcsdZXGgju6Pd6AbBEBE9hr2P+a0dcnf4N9++V4tVm6ElYwRD60G/f5
	 tVvWtVnmFYCsx6PLT2CwSs7uat+jQiXJVd8Um2DavWNq24p0XAwRiK9z7TH0R5L6wMwyY
	 cEKnVyy15t65f4/4EBmcUMXwmImeAIY+VZnnUbgeorAhFjUzQmhxOkwWtIanRoE/trA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=7YVhkCvxLZFl0Q7yt62issvZVGdgvOx8v6fv1Z8UcXw=;
	b=MqdGQXxaDjG4+o2fEwSd7z3uX8MMzRdn5YusDOBr25YWEA7bNSQfkI67+0wP0PnUiuQ2
	 27F2ryXXqVIeQhbpd/ntnSN5YFnn6Td4fZ981M/8/q7gcrrt2vcJP6H+gGpMAbVAKz0pC
	 YRppFG+HuNxFw9AmdbACxkVvhs1v+LJOADRyurlUVvG3m1+oOEaeZukKCWCLu3lrXSzyS
	 Bk4ydMlscyTDM4ehfHfjcK6MWmQxY8vqk7yB6gWqQI4QRi2kXqdl/25cw9LD+UiNQgR7I
	 rv8V9+NJT+nCxQ9DA7BoSGYdX6mc9hcSAhlw1piA4XZ8Gf61JqH4RmdSh5IM1efyFiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nnce2NG3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D33606A321
	for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 22:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3D33606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nnce2NG3
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-680956596cbso1150947d50.0
        for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 14:46:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797374788; cv=none;
        d=google.com; s=arc-20260327;
        b=LnNPajX5S0gYCtJaD5DhLfNHPzz8rS25hcW7Lf2/xWUUBDcXY/sOcep9A1NJ/nfEE2
         CIkKoEWuaVgC3SGLExeOslQdosIYxGZAY8EiaQkQqNDLOgoFUPtZuMs3ovH4Trp0yqoC
         sTAJsyfoUnDBBAtJNRxg32d/fPx9QYdunSjkZ5ziflcKhSoQIx4LkeJbTnHEY1z9QIE8
         rCVlCTnxqX6DBuPKq/aPEQz5hjqVgVSSqcMHex2PkFgthDqvBKvoYv1KSg6yTOrAwVDg
         dVJKONfq+eTdLEIazTIvmArawfEempHhkbEkZCqZn41yjBF5E0vhnnCUx2jrpM06PYv3
         xM+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7YVhkCvxLZFl0Q7yt62issvZVGdgvOx8v6fv1Z8UcXw=;
        fh=7FS+obvh528Ojm/m81miSErWgQPcHz0V13ZLskORZ5M=;
        b=bjsXccv12jcQo5EEEY1Ca3sPMmdhUP9quiO3xblWuxF6FFWXHU+nD9p0YeHwcQQFjT
         v8RZr/+AvxoDKPbRX3LqIvaHIqMYmB4ZesIYclE9oO7h14F3POnem1KLqc4/eMxH1p5F
         wzo40eKXhWN8fFl8vGmvB6b3uLLOmw4unFBOthRf/9EYTTtm/bQISoswNx/wqQkp2O5k
         hH4xsl166dFNZqYq/iZoma0rafvT7r798VY3Rpw9OQSnaUScT0mpMouDXvIPYYkm2+nQ
         rYc+oBz5aR1bogu1EXvAkTiPtIFT+a1b2ykWFm2BFHXXtQkyAKekeJwoWUN9pjB9DE+k
         ttTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374788; x=1797979588; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7YVhkCvxLZFl0Q7yt62issvZVGdgvOx8v6fv1Z8UcXw=;
        b=Nnce2NG33LtMraOG7wi2LLv7RGVujbD8wLAET0vDhbT9UvJ/ydZwS5EI8U4sKEqsNI
         128GSQ6zuFfVm7QD9qf7DoJbSyLEBog7Qw1oTiITms0LJnofK9Vt5tO612WBYFUZK0zM
         vq72AZkhttbybYD+rNOcTqqdAnNoeshMYakvVL+0NTHta8XjqOWHyfp+hzsZWb5dagQf
         iRUi7iEqIgCxhKvw0Lyzare+FbFEmjh3cSA49mN60F8iVI7sQuby99aC9E2C5FZtTzwV
         H91STKTwmkbjy4pKJggC/CTbFPjQs9vzfCEnzO+3CpLEHJHzDalqdgDaE/gBMawoLmqj
         92hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374788; x=1797979588;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7YVhkCvxLZFl0Q7yt62issvZVGdgvOx8v6fv1Z8UcXw=;
        b=l+JaMJFp+qZHQlc5NTf2W9LJr3VYUIzvwK+Z4vA+J0Ty+ZOSyJysZGTUC6oFasQ0XB
         aZbNX+oGaQ9BvPhBpn6/vTzUb/wTb8v9qqIuXYonD9vMD3fO9sruTDC2BcsDBUSVaGrY
         6+C2XuYpUoF26/V0vv5JgcWtozhsUivDLTDXLqgQgDjkzS7PJrcRpXTflJ/JanuigR+7
         Vgkzjse4T0O5MmNQr/hRUrI1U9YDXjFvPWfARXTNZ8A99qo5LlePEYZev3udA64CjX3k
         /c+14p8cO6v2MXLYj92jVHpZiOiDjopXNdmEBzWXLiNpOXjVJWMlnSo8u0muiKt5/1zD
         w4mw==
X-Gm-Message-State: AB4q+uFhWxrQ3GATHtToM7qsPaPTvG3v3SjvU59zqZWTWTX1Vfq/Uvlf
	h2Fm8vDQHZIqKBr3nM3QcUTztVVmbJkZy/fMNX+Rb5mCo3fCHpCM0fJndhygiTEqQKvTVtCpr6y
	D76fdXkMo/CKgpBhPcfKxvC/VS17vUJg=
X-Gm-Gg: AZFdTZdCn7TDMUgeKjJ7YxcfTOiEmi928OQpkDzLTXlnPYYZKEzWaWZZZkvlAQ5v5Nz
	OCdUWMCy9EvEnduefcsQaWaEtJRFILnQJxh+nW1SArO+P4eMPudznOVlSz4TVwnykHQGrGzdeoK
	WgliPZPv/adttnoyPmFwY5fS2jBWJUPOag5KKNUMkuEmOiKh3T2+UxNHwX8F1TtNTgCC+pQ3woX
	LE5d96fFXNUc2eY2dTEx+gFmN9fKTkdNTHoL/0slUDcCYn8lBtBc2XMVAJKJQb98dzLCCEBOLNY
	wLx9gqCksrCWREcmLtm0hTZbmYXH53R5XPBfS6Bw/feua0kmbo4I1fJ/6iRuaowC9b+h4E293Yr
	0x/hqnN0nP5dkjScKrJ2MSaUeJ14p9BI5VROuDhQhJUthJhlaKq3fREBhP+5M1Tl862e74/GVuV
	bHN8sRTQ==
X-Received: by 2002:a05:690e:47dd:10b0:67d:eb6d:7421 with SMTP id
 956f58d0204a3-680a45206a4mr191869d50.88.1797374787849; Tue, 15 Dec 2026
 14:46:27 -0800 (PST)
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
 <20261206182304.105150-4-prasanth.padarthi10@gmail.com> <20261207-tweed-excretion-df315bcd8634@spud>
 <CAMFFDGi3TQcu_hVQ14oGzUjPEU4JUwvaz25jfQLXvvHeT=_2zw@mail.gmail.com> <20261215-handclap-choking-96fa99fa0ca7@spud>
In-Reply-To: <20261215-handclap-choking-96fa99fa0ca7@spud>
From: Prasanth <prasanth.padarthi10@gmail.com>
Date: Wed, 16 Dec 2026 04:16:16 +0530
X-Gm-Features: Aa3M54rF5_6tZr_XJSdDAuvhS26vbrp3uuY4ktxxk0p8tO3mKxTyHqaDUVmkJOs
Message-ID: <CAMFFDGh-o53xgBtgikKpHm4B3NE-cB2aWcxgpqixmBpcrofcHw@mail.gmail.com>
Subject: Re: [RFC PATCH v1 3/6] dt-bindings: remoteproc: Add ASPEED AST2600 SSP
To: Conor Dooley <conor@kernel.org>
Cc: linux-remoteproc@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, Shuah Khan <shuah@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Secondly, this is fine to keep if there is a user and as required if it
> is always present. It's actually preferred to be as complete as
> possible.

Thanks, Conor. I'll keep aspeed,scu required in the next revision.
The current lab driver uses the SCU phandle to control the CM3 enable
and reset bits and to program the SSP DDR window. I'll explain that
in the binding commit message.

> That said, if this scu controls the SSP, does that mean linux also
> should control the clocks etc of this device?

The lab driver starts and stops the CM3 through SCUA00 on the
B650D4U. Those tests used the board's existing boot-time clock
configuration. I haven't established whether the SSP has a separate
clock gate that Linux needs to manage. I'll check that before
finalizing the binding. If Linux needs to manage a separate clock
input, I'll describe it in the binding and use the clock framework.

Thanks,
Prasanth
