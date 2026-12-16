Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417135;
	b=f5K5k0rK7LZckZAir4rF4C+vY6UudFluk3vmAHZNpcvLIfX2qyiDI6/C6dlLMHYlIpIn
	 0kh7uPbh/+8/PFnlrR4LFsAYfa3CPbbCwxWywa+eT+IAR4DrgVFSUyb330aHMwmty6wB1
	 iv/xuaRKAeMGGQn+4E+6EeQMY9HkzH1FrAZSwCRIhKClYZdxTO2wvAgHN1w2AsDpg0q5e
	 5/e/q4rR1AR5dr+ODNz0nV3VyYkxjz592QXIAlV1DYnXuajJ7o9uZn2zQIajFHRwpwBFC
	 N51qTJjPbyn2nZMjmp5nli2eooFD7aTiR1MiSUcE8J2hJmqZeznXF2V+Tom4W5SwiUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417135;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=ZW+qCAi6RyHmd/9kHI8KhJ8I2jp68LmkUxXWYvJ65RM=;
	b=hgcOHit6MKftWXyOPZmT4P+iOA/Nn1lqsJ7ULXidIUS+pfCfgnKhj+A5xESMEHjqp3e6
	 QK3UBP3JUkmv9SakUnsV3NtNBCAjQ3u03GvZ9Jc9mlc1shngss/JssFKa0Xpuy2AzqMMn
	 bITuqz+cIFAqbGWNB+FTcis0ClMgZw1wz/ENk3Yx4WuC6m2DizJMnXYT7Kt7ZG9aYzJi2
	 TIOccnvVe4GMaqjkvUR/3u7Hwxs7tDqHcThL5g6DM+9BHrY+9eZoZ0QY8yHJmbryzCQNu
	 kL0GNNhIqK7uuZA3jJP7bfH8hMwEws/f8ngWJ//PlgtwnTaxYEgr2ePKB3OHmShbV9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iiWG809Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8DCB606A32C;
	Wed, 16 Dec 2026 10:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iiWG809Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EEDC1F01562;
	Wed, 16 Dec 2026 10:32:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417135;
	bh=ZW+qCAi6RyHmd/9kHI8KhJ8I2jp68LmkUxXWYvJ65RM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=iiWG809YJc4K3q5bpOiw28zjT5bxHrIB/gcG+skCsiKddA1diMKkcbVJ6d6+u88dl
	 p6czzT8j3PF0vuwnCb86mStHpPKWGmo5kBimfiMIAtUEqGd7qRud4Ve5DX1Q7rTANR
	 LT/F/UulpoDfyVXJ+VW9WVzZDlBZkpinxZC6prrTl59xjE4EiMaZuebAwtFKvkX5UU
	 rJbyGwMXjeQuT9AHiqE6ndP1mm339EGiQeBcf4IG4JMPWpiBn8nMiJaa5fYDRlAQMN
	 nS1M4p9HEmiBElrcP8GOvREZN7AJdevlZNmCmhWSGSd6BUeJ2KlaA8Fy3LL+z9pWEl
	 uLRBV1/xDO9JA==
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
Subject: Re: [PATCH v2 1/3] dt-bindings: remoteproc: qcom,sm8550-pas: Add
 Camano ADSP
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Luca Weiss <luca.weiss@fairphone.com>, linux-arm-msm@vger.kernel.org, 
 linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261214-camano-remoteproc-v2-1-a04dc8dc8d0f@inferno0230.in>
References: <20261214-camano-remoteproc-v2-0-a04dc8dc8d0f@inferno0230.in>
 <20261214-camano-remoteproc-v2-1-a04dc8dc8d0f@inferno0230.in>
Date: Wed, 16 Dec 2026 11:32:11 +0100
Message-Id: <179741713185.18224.4624953939642670550.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-14 18:45 +0000, Aditya Choudhury wrote:
> Document the compatible string for the ADSP Peripheral Authentication
> Service on the Qualcomm Camano SoC. It is compatible with the SM8550 ADSP
> and can fallback to it, except for one additional interrupt
> ("shutdown-ack").
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/remoteproc/qcom,sm8550-pas.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
